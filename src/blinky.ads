package Blinky is

   task Blink with CPU => 2;
   --  Task which runs on the second core and updates the LED.
   --
   --  Use Blink_Control to request this task to change the LED state.

   protected Blink_Control is
      procedure On;
      procedure Off;
      procedure Toggle;
      function Is_On return Boolean;

      entry Wait (Status : out Boolean);

   private
      Current_Status : Boolean := False;
      Status_Changed : Boolean := True;
   end Blink_Control;

end Blinky;