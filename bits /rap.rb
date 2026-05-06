# Título: Trap Dark Composition (Remix)
# BPM de Trap estándar: 140-160 (el tuyo de 160 es perfecto)
use_bpm 160

# --- VARIABLES DE MEZCLA ---
vol_808 = 1.5
vol_piano = 0.8

# --- INSTRUMENTOS Y SINTES ---

live_loop :dark_piano do
  use_synth :piano
  with_fx :reverb, mix: 0.7, room: 0.8 do
    with_fx :lpf, cutoff: 90 do # Cortamos agudos para que suene más misterioso
      # Estructura armónica basada en tu progresión
      # Cm -> Ab -> Gm -> Bb
      play_pattern_timed [:c4, :eb4, :g4, :eb4], [0.5, 0.5, 1, 1], sustain: 0.8, amp: vol_piano
      sleep 1
      play_pattern_timed [:ab3, :c4, :eb4, :c4], [0.5, 0.5, 1, 1], sustain: 0.8, amp: vol_piano
      sleep 1
      play_pattern_timed [:g3, :bb3, :d4, :bb3], [0.5, 0.5, 1, 1], sustain: 0.8, amp: vol_piano
      sleep 1
      play_pattern_timed [:bb3, :d4, :f4, :d4], [0.5, 0.5, 1, 1], sustain: 0.8, amp: vol_piano
      sleep 1
    end
  end
end

# El alma del Trap: El Bajo 808
live_loop :sub_808 do
  sync :dark_piano
  use_synth :subpulse
  # Progresión de bajos: C -> Ab -> G -> Bb
  notes = [:c2, :ab1, :g1, :bb1]
  
  with_fx :distortion, distort: 0.4, mix: 0.3 do # Saturación para que se escuche en móviles
    notes.each do |n|
      play n, attack: 0.01, release: 1.5, amp: vol_808
      # Patrón sincopado típico de Trap
      sleep 2.5
      play n, attack: 0.01, release: 0.4, amp: vol_808 * 0.8 if one_in(2)
      sleep 1.5
    end
  end
end

# Cajas (Snares) - Se mueven al tiempo 3 (en escala de 4) o al 1.5 y 3.5
live_loop :snare_trap do
  sync :dark_piano
  sleep 2 # El snare de trap suele ir en el tercer tiempo
  with_fx :reverb, mix: 0.3 do
    sample :sn_dnb, rate: 1.2, amp: 1.2, finish: 0.5
    sample :elec_filt_snare, amp: 0.5 # Capa extra para más impacto
  end
  sleep 2
end

# Hi-Hats con Rolls automáticos
live_loop :hihats do
  sync :dark_piano
  6.times do
    sample :drum_cymbal_closed, amp: rrand(0.5, 0.9), rate: 1.5
    sleep 0.5
  end
  # El "Roll" de final de frase
  4.times do
    sample :drum_cymbal_closed, amp: 0.7, rate: 2
    sleep 0.125
  end
end

# Kicks con más pegada
live_loop :kick_trap do
  sync :dark_piano
  sample :bd_tek, amp: 1.5, compression: 1
  sleep 1.5
  sample :bd_tek, amp: 1.2 if one_in(3)
  sleep 0.5
  sample :bd_tek, amp: 1.4
  sleep 2
end

# Atmósfera de fondo
live_loop :ambient_pad do
  use_synth :hollow
  with_fx :reverb, room: 1 do
    play_chord [:c3, :eb3, :g3], sustain: 8, release: 4, amp: 0.4
    sleep 16
  end
end