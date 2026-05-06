# Título: "TECHNO MONOLITH: Final Corrected Edition"
# BPM: 128 | Ciclos de 24 compases (45s aprox)

use_bpm 128

# --- DASHBOARD ---
set :ciclo, 24
set :mood, 1
set :intensity, 0.5

# --- DIRECTOR ---
live_loop :conductor do
  m = tick(:measure)
  c = get[:ciclo]
  
  if m % c == 0
    new_mood = [1, 2, 3].choose
    set :mood, new_mood
    puts "--- TRANSICIÓN: Mood #{new_mood} ---"
  end
  
  set :is_trans, (m % c >= c - 4)
  set :ramp, (m % c).to_f / c
  
  sleep 4
end

# --- PERCUSIÓN PESADA ---

live_loop :kick_engine do
  sync :conductor
  # Compresión y distorsión para un bombo de Techno Berlín
  with_fx :distortion, distort: 0.2, mix: 0.3 do
    16.times do
      sample :bd_tek, amp: 1.8, rate: 0.95
      sample :bd_tek, amp: 0.4, rate: 1.2, lpf: 80 if one_in(6)
      sleep 1
    end
  end
end

live_loop :claps_layer do
  sync :conductor
  stop if get[:mood] == 1
  
  with_fx :reverb, room: 0.8, mix: 0.4 do
    with_fx :echo, phase: 0.75, decay: 2, mix: 0.2 do
      16.times do
        sleep 1
        if factor?(look, 2)
          sample :elec_hi_snare, amp: 0.5, rate: 0.8
          sleep 0
        end
      end
    end
  end
end

live_loop :hats_modular do
  sync :conductor
  p = get[:ramp]
  with_fx :hpf, cutoff: 115 do
    32.times do
      sample :drum_cymbal_closed, amp: rrand(0.2, 0.4), rate: 2
      if factor?(look, 2)
        sample :drum_cymbal_open, amp: 0.3, finish: 0.1 if one_in(2)
      end
      sleep 0.5
    end
  end
end

# --- SÍNTESIS ---

live_loop :stabs_engine do
  sync :conductor
  use_synth :prophet
  # CORRECCIÓN AQUÍ: :m9 en lugar de :minor9
  notas = (chord :c2, :m9)
  p = get[:ramp]
  t = get[:is_trans]
  
  cutoff_dyn = t ? 115 : (75 + p * 35)
  
  with_fx :reverb, room: 0.9 do
    8.times do
      play notas, amp: 0.25, release: 0.3, cutoff: cutoff_dyn, res: 0.7
      sleep 0.75
      play notas, amp: 0.1, release: 0.1, cutoff: cutoff_dyn - 10
      sleep 1.25
      play notas, amp: 0.15, release: 0.2, cutoff: cutoff_dyn + 5
      sleep 2
    end
  end
end

live_loop :acid_core do
  sync :conductor
  if get[:mood] == 3
    use_synth :tb303
    # CORRECCIÓN AQUÍ: :distortion
    with_fx :distortion, distort: 0.6 do
      with_fx :rlpf, cutoff: 80, res: 0.8 do |f|
        32.times do
          n = (ring :c2, :c2, :eb2, :f2, :bb1, :c1).tick(:acid)
          control f, cutoff: rrand(75, 110)
          play n, release: 0.12, amp: 0.12, wave: 1
          sleep 0.25
        end
      end
    end
  else
    sleep 4
  end
end

live_loop :industrial_noise do
  sync :conductor
  use_synth :noise
  with_fx :slicer, phase: 0.25, wave: 1, mix: 0.4 do
    with_fx :lpf, cutoff: 65 do
      play :c1, amp: 0.04, release: 4, sustain: 4
      sleep 8
    end
  end
end

live_loop :riser_fx do
  sync :conductor
  if get[:is_trans]
    use_synth :sine
    with_fx :reverb, room: 1 do
      n = play :c1, slide: 4, release: 4, amp: 0.2
      control n, note: :c4
      sleep 4
    end
  else
    sleep 4
  end
end