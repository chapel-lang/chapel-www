use Common, CTypes, DynamicLibrary;

var lib = load('Library', directory='./lib');

type prepareClassType = proc(makeSubclass: bool): c_ptr(void),
     useClassType = proc(ptr: c_ptr(void)): void;

const prepareClass = lib.retrieve('prepareClass', prepareClassType),
      useClass = lib.retrieve('useClass', useClassType);

const p1 = prepareClass(false): unmanaged BaseClass?,
      p2 = prepareClass(true): unmanaged BaseClass?,
      p3 = new BaseClass(),
      p4: BaseClass = new DerivedClass();

useClass(c_ptrTo(p1));
useClass(c_ptrTo(p2));
useClass(c_ptrTo(p3));
useClass(c_ptrTo(p4));

p1!.sayHello();
p2!.sayHello();
p3.sayHello();
p4.sayHello();
