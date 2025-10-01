with RP.GPIO;
with Pico;

package body Blinky is

   task body Blink is
      Status : Boolean;

   begin
      Pico.LED.Configure (RP.GPIO.Output);

      loop
         Blink_Control.Wait (Status);

         if Status then
            Pico.LED.Set;
         else
            Pico.LED.Clear;
         end if;
      end loop;
   end Blink;

   protected body Blink_Control is

      procedure On is
      begin
         Current_Status := True;
         Status_Changed := True;
      end On;

      procedure Off is
      begin
         Current_Status := False;
         Status_Changed := True;
      end Off;

      procedure Toggle is
      begin
         Current_Status := not Current_Status;
         Status_Changed := True;
      end Toggle;

      function Is_On return Boolean is (Current_Status);

      entry Wait (Status : out Boolean)
      when Status_Changed is
      begin
         Status         := Current_Status;
         Status_Changed := False;
      end Wait;

   end Blink_Control;

end Blinky;