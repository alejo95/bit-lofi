# bit 4 songs, the position is the time
#velocidad de la musica
use_bpm 100

#16 tiempos los bets estan siguiente
a = [1,0,1,0,2,1,0,0,1,0,0,0,2,1,0,2]

live_loop :drum_1 do
  16.times do |i|
    puts i, a
    sample :bd_haus if a[i] == 1
    sample :sn_zome if a[i] == 2
    sleep 0.25
  end
end


b = [1,1,1,2,1,0,1,0,1,0,1,1,2,1,0,1]

live_loop :drum_2 do
  16.times do |i|
    puts i, b
    sample :drum_cymbal_closed if b[i] == 1
    sample :drum_cymbal_pedal if b[i] == 2
    sleep 0.25
  end
end


live_loop :bass do
  use_synth :fm
  
  notes = [:c-1, :eb2, :g9-1, :g-1,
           :c2, :c2, :bb1, :g2,
           :c-1, :eb2, :g-1, :bb-1,
           :c2, :c2, :g2, :eb2]
  
  16.times do |i|
    
    play notes[i], release: 0.3, amp: 1.2
    
    sleep 0.5
  end
end

