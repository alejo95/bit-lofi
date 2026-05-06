# Welcome to Sonic Pi

# Título: "Generador de Estructura Lo-Fi Viral"
# Estilo: Evolutivo / Humano
use_bpm 82

# --- 1. GENERADORES DE PATRONES (MÉTODOS) ---

# Método para generar un patrón de batería diferente cada vez
define :get_drum_pattern do
  # 0 = silencio, 1 = bombo, 2 = bombo suave
  return [1, 0, 0, 0, 2, 0, 1, 0].shuffle.ring
end

# Método para generar variaciones de la melodía
define :get_melodic_phrase do |scale_type|
  # Crea una frase de 8 notas basada en probabilidad
  phrase = []
  8.times do
    if one_in(3)
      phrase << scale_type.choose
    else
      phrase << :rest
    end
  end
  return phrase.ring
end

# --- 2. VARIABLES DE ESTADO ---
# Esto permite que el video tenga una "narrativa"
set :mood, 0 # 0: Intro, 1: Main Beat, 2: Solo, 3: Breakdown

# --- 3. LOOPS EVOLUTIVOS ---

# Controlador de la estructura (Cambia el estado cada 16 tiempos)
live_loop :director do
  set :mood, 0 # Intro
  sleep 16
  set :mood, 1 # Entran baterías
  sleep 32
  set :mood, 2 # Solo de piano
  sleep 16
  set :mood, 3 # Solo ambiente
  sleep 16
end

# AMBIENTE (Nunca para)
live_loop :atmosfera do
  use_synth :bnoise
  with_fx :lpf, cutoff: 45 do
    play :c4, amp: rrand(0.02, 0.04), sustain: 4, release: 2
    sleep 4
  end
end

# PIANO DINÁMICO
live_loop :piano_evolutivo do
  tick
  mood_actual = get[:mood]
  
  # Cambia el acorde según el tick, pero el volumen según el MOOD
  acordes = [[:c3, :eb3, :g3, :bb3], [:f2, :ab2, :c3, :eb3]].ring
  vol = (mood_actual == 3) ? 0.3 : 0.6 # Más suave en el breakdown
  
  with_fx :reverb, room: 0.8 do
    with_fx :lpf, cutoff: 80 do
      # Humanización de las notas
      acordes.look.each do |n|
        play n, amp: vol + rrand(-0.1, 0.1), release: 4
        sleep rrand(0.01, 0.04)
      end
      sleep 4 - 0.05
    end
  end
end

# BATERÍA GENERATIVA
live_loop :drums_variantes do
  sync :piano_evolutivo
  mood_actual = get[:mood]
  
  # Si es Intro (0) o Breakdown (3), no hay batería
  stop if (mood_actual == 0 || mood_actual == 3)
  
  # Generamos un patrón nuevo para este compás
  patron = get_drum_pattern
  
  8.times do
    current_beat = patron.tick
    sample :bd_mele, amp: 1.2 if current_beat == 1
    sample :bd_mele, amp: 0.6 if current_beat == 2
    
    # Snare fijo en el tiempo 4 y 8 para mantener el orden
    sample :sn_generic, amp: 0.7, rate: 0.8 if look == 3 || look == 7
    
    sleep 0.5
  end
end

# MELODÍA QUE VARÍA POR SECCIONES
live_loop :melodia_infinita do
  sync :piano_evolutivo
  mood_actual = get[:mood]
  
  # Solo suena fuerte en el estado de "Solo" (2)
  use_synth :pretty_bell
  vol_mel = (mood_actual == 2) ? 0.4 : 0.1
  
  # Obtenemos una frase nueva basada en la escala menor
  frase = get_melodic_phrase(scale(:c4, :minor_pentatonic))
  
  8.times do
    n = frase.tick
    unless n == :rest
      play n, amp: vol_mel, release: 1.5, pan: rrand(-0.5, 0.5)
    end
    sleep 0.5
  end
end