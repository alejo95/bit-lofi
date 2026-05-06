use_bpm 120

# =========================
# 🎛️ CONTROLES GLOBALES
# =========================
kick_amp = 1
snare_amp = 4
bass_amp = 0.25
hat_amp = 0
pad_amp = 2

cutoff_base = 90
melody_rate = 1
echo_mix = 0

# =========================
# 🥁 KICK
# =========================
live_loop :kick do
  sample :bd_haus, amp: kick_amp
  sleep 1
end

# =========================
# 🥁 SNARE
# =========================
live_loop :snare do
  sleep 1
  sample :sn_dolf, amp: snare_amp
  sleep 1
end

# =========================
# 🎩 HIHATS
# =========================
live_loop :hats do
  8.times do
    sample :drum_cymbal_closed,
      amp: hat_amp * rrand(0.8, 1.2)
    
    sleep 0.25 + rrand(-0.01, 0.02)
  end
end

# =========================
# 🎸 BASS (Daft Punk style)
# =========================
live_loop :bass do
  use_synth :tb303
  
  notes = [:c2, :c2, :eb2, :g2,
           :c2, :c2, :bb1, :g2]
  
  notes.each do |n|
    
    play n,
      amp: bass_amp,
      cutoff: rrand(cutoff_base - 10, cutoff_base + 20),
      release: 0.3
    
    sleep 0.5 + rrand(-0.01, 0.02)
  end
end

# =========================
# 🎹 CHORDS (melodic techno)
# =========================
live_loop :chords do
  use_synth :prophet
  
  with_fx :reverb, mix: 0.5 do
    
    play_chord [:c4, :e4, :g4], amp: 1
    sleep 2
    
    play_chord [:a3, :c4, :e4], amp: 1
    sleep 2
    
    play_chord [:f3, :a3, :c4], amp: 1
    sleep 2
    
    play_chord [:g3, :b3, :d4], amp: 1
    sleep 2
  end
end

# =========================
# 🎤 LEAD (robot melody)
# =========================
live_loop :lead do
  use_synth :blade
  
  with_fx :echo, phase: 0.75, mix: echo_mix do
    
    play_pattern_timed [:e5, :g5, :a5, :g5, :e5],
      [melody_rate],
      release: 0.3,
      amp: 0.8
  end
end

# =========================
# 🌌 PAD ATMOSFÉRICO
# =========================
live_loop :pad do
  use_synth :hollow
  
  with_fx :reverb, mix: 0.7, room: 0.9 do
    with_fx :echo, mix: 0.3, phase: 1 do
      
      play_chord [:c3, :g3, :eb3],
        amp: pad_amp,
        release: 4
      
      sleep 4
      
      play_chord [:a2, :e3, :c3],
        amp: pad_amp,
        release: 4
      
      sleep 4
    end
  end
end