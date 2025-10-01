with Ada.Real_Time; use Ada.Real_Time;
with Blinky;

--  The environment task runs on the first CPU and periodically requests the
--  task on the second CPU to toggle the LED state (via the Blink_Control
--  protected object).

procedure Pico_Smp_Demo is
   Period : constant Ada.Real_Time.Time_Span := Milliseconds (500);
   Next   : Time;

begin
   Next := Ada.Real_Time.Clock;

   loop
      Blinky.Blink_Control.Toggle;

      Next := Next + Period;
      delay until Next;
   end loop;
end Pico_Smp_Demo;
