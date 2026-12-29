import utest.Test;
import utest.Assert;

enum First
{
   One;
   Two(value:Int);
}

enum Second
{
   Three;
   Four(value:Dynamic);
}

class TestEnum extends Test
{
   static function held(value:Dynamic):Dynamic
   {
      return value;
   }

   static function asFirst(value:Dynamic):First
   {
      return cast(value, First);
   }

   static function asSecond(value:Dynamic):Second
   {
      return cast(value, Second);
   }

   static function caught(value:Dynamic):String
   {
      try
      {
         throw value;
      }
      catch (e:Second)
      {
         return "second";
      }
      catch (e:First)
      {
         return "first";
      }
   }

   public function testIs()
   {
      Assert.isTrue(Std.isOfType(held(One), First));
      Assert.isTrue(Std.isOfType(held(Two(1)), First));
      Assert.isFalse(Std.isOfType(held(One), Second));
      Assert.isFalse(Std.isOfType(held(Two(1)), Second));
      Assert.isFalse(Std.isOfType(held("One"), First));
      Assert.isFalse(Std.isOfType(held(null), First));
   }

   public function testCast()
   {
      Assert.isTrue(Type.enumEq(Two(1), asFirst(Two(1))));
      Assert.isTrue(asSecond(null) == null);
      Assert.raises(function() asSecond(Two(1)));
   }

   public function testCatch()
   {
      Assert.equals("first", caught(One));
      Assert.equals("first", caught(Two(1)));
      Assert.equals("second", caught(Three));
   }

   public function testClassAndEnum()
   {
      Assert.isTrue(Std.isOfType(held(First), Enum));
      Assert.isFalse(Std.isOfType(held(First), Class));
      Assert.isTrue(Std.isOfType(held(TestEnum), Class));
      Assert.isFalse(Std.isOfType(held(TestEnum), Enum));
      Assert.isFalse(Std.isOfType(held(One), Enum));
   }
}
