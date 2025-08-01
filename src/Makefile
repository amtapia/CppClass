SRC=point2D.cc point3D.cc
OBJ=$(SRC:.cc=.o)

INC= -I../inc/

LIBNAME=libPoints.a

all: lib

lib:$(OBJ)
	rm -f ../lib/$(LIBNAME) 
	ar -rcv $(LIBNAME) $(OBJ)	
	mv $(LIBNAME) ../lib

.cc.o:
	g++ -c $(INC) -o $@  $<

clean:
	rm -f $(OBJ) $(LIBNAME)
	rm -f ../lib/$(LIBNAME)
