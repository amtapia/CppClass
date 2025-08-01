SRC=prog.cc 
OBJ=$(SRC:.cc=.o)
EXE=$(SRC:.cc=)

INC= -I./inc/
LIB= -L./lib 
LIBS = -lPoints

CXX = g++
CXXFLAGS = -Wall -std=c++17 $(INC)

all: $(EXE)

$(EXE): $(OBJ)
	$(CXX) -v $(OBJ) $(LIB) $(LIBS) -o $@

%.o: %.cc
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(OBJ) $(EXE)
