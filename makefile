#*******************************************************************************
# File name        : makefile
# File description : C Stack implementation
# Author           : ronyett
#*******************************************************************************

SRC_DIR			= ./src
TEST_DIR        = ./tests
OBJECT_DIR		= $(SRC_DIR)/object
INCLUDE_DIR     = -I ./include
INCLUDE_DIR     += -I ./tests
IS_CYGWIN       := $(if $(wildcard /usr/bin/uname.exe),CYGWIN,)
ifeq ($(IS_CYGWIN),CYGWIN)
CC              = gcc
LINK            = gcc
AR              = ar
CHK             = checkmk
MAKE_DIR_CMD    = mkdir -p $(OBJECT_DIR)
RM              = rm -f
else
CYGWIN_ROOT     ?= C:/cygwin64
override SHELL := $(COMSPEC)
CC              = $(CYGWIN_ROOT)/bin/gcc.exe
LINK            = $(CYGWIN_ROOT)/bin/gcc.exe
AR              = $(CYGWIN_ROOT)/bin/ar.exe
CHK             = $(CYGWIN_ROOT)/bin/checkmk.exe
MAKE_DIR_CMD    = if not exist "$(subst /,\,$(OBJECT_DIR))" mkdir "$(subst /,\,$(OBJECT_DIR))"
RM              = del /Q
endif

ifeq ($(IS_CYGWIN),CYGWIN)
CHECK_FOR_CHK	:=	$(shell command -v $(CHK) 2> /dev/null)
else
CHECK_FOR_CHK	:=	$(shell if exist "$(subst /,\,$(CHK))" echo found)
endif

.DEFAULT_GOAL := all

#*******************************************************************************
# Build options
#*******************************************************************************

# gcov and gprof build options
COVPFLAGS		= 	-fprofile-arcs -ftest-coverage
PROFLAGS		= 	-pg
#PFLAGS			= 	$(COVFLAGS)

# Main CC and Link build strings
DEBUG			= 	-g

CFLAGS			+= 	-c 
CFLAGS          += -std=c99
CFLAGS          += -Wall -pedantic
CFLAGS          += $(INCLUDE_DIR)
CFLAGS          += $(PFLAGS)
CFLAGS          += $(DEBUG)
$(info [DBG] CFLAGS = $(CFLAGS))
LFLAGS = $(PFLAGS) -L.

# -DDEBUG_TRACE	Will turn on deep trace per function
# -DEXCEPTION	Will use the real exceptions with the 'try' that's in the test harness

#
# Code checking with splint
#
CODE_CHECK       = 	splint
CODE_CHECK_ARGS	 = 	-showfunc -mustfreefresh -nullpass -nullret -noeffect
CODE_CHECK_ARGS  += -I ./include -I ./tests

#
# Libs, objs targets
# libstack library is built from trap handling and the stack implementation. 
#
OBJS  		     =	$(OBJECT_DIR)/main.o 		\
		       		$(OBJECT_DIR)/test_empty.o	\
		       		$(OBJECT_DIR)/test_push.o	\
		       		$(OBJECT_DIR)/test_size.o	\
		       		$(OBJECT_DIR)/test_swap.o	\
		       		$(OBJECT_DIR)/test_pop.o	\
		       		$(OBJECT_DIR)/test_top.o	

LIBS  		     = libstack.a

TEST_STACK 	     = $(TEST_DIR)/stack_test.ts

#*******************************************************************************
# Build targets:
# all		Creates object directory, builds executable and runs checker
# lib		Build only the list library, no test harness
# splint-it	run the Syntax checker
# clean		Delete object and library files
#*******************************************************************************

.PHONY: help all lib test_harness unity_test_harness splint-it clean

help:
	@echo "Stack Library Makefile"
	@echo "======================"
	@echo ""
	@echo "Available targets:"
	@echo "  all                  - Build everything (default): creates object directory,"
	@echo "                         builds executables, and runs test harnesses"
	@echo "  lib                  - Build only the stack library (libstack.a)"
	@echo "  stack.exe            - Build the main stack executable"
	@echo "  test_harness         - Build and run Check framework test harness"
	@echo "  unity_test_harness   - Build Unity test harness (unitytest.exe)"
	@echo "  splint-it            - Run splint syntax checker on source files"
	@echo "  clean                - Remove all generated files (objects, libraries, executables)"
	@echo "  help                 - Display this help message"
	@echo ""
	@echo "Build options:"
	@echo "  PFLAGS=$(COVPFLAGS)  - Enable code coverage profiling"
	@echo "  PFLAGS=$(PROFLAGS)   - Enable gprof profiling"
	@echo ""

ifeq ($(IS_CYGWIN),CYGWIN)
all:	$(OBJECT_DIR) stack.exe libstack.a test_harness unity_test_harness
else
all:
	"$(CYGWIN_ROOT)/bin/bash.exe" -lc "cd '$(CURDIR)' && export PATH=/usr/bin:/bin:\$$PATH; make all"
endif

lib:	$(LIBS)

stack.exe:	$(OBJS) $(LIBS)
	$(LINK) $(OBJS) $(LFLAGS) -lstack -o stack.exe

libstack.a:	$(OBJECT_DIR)/stack.o $(OBJECT_DIR)/trap.o
	$(AR) rcs libstack.a $(OBJECT_DIR)/stack.o $(OBJECT_DIR)/trap.o

$(OBJECT_DIR):
	-$(MAKE_DIR_CMD)

$(OBJECT_DIR)/main.o:		$(SRC_DIR)/main.c
	$(CC) $(CFLAGS) $(DEBUG) $(SRC_DIR)/main.c -o $(OBJECT_DIR)/main.o
	
# Stack library components
$(OBJECT_DIR)/stack.o:	$(SRC_DIR)/stack.c
	$(CC) $(CFLAGS) $(DEBUG) $(SRC_DIR)/stack.c -o $(OBJECT_DIR)/stack.o
$(OBJECT_DIR)/trap.o:		$(SRC_DIR)/trap.c
	$(CC) $(CFLAGS) $(DEBUG) $(SRC_DIR)/trap.c -o $(OBJECT_DIR)/trap.o

# Test harness library components
$(OBJECT_DIR)/test_empty.o:	$(TEST_DIR)/test_empty.c
	$(CC) $(CFLAGS) $(DEBUG) $(TEST_DIR)/test_empty.c -o $(OBJECT_DIR)/test_empty.o
$(OBJECT_DIR)/test_push.o:	$(TEST_DIR)/test_push.c
	$(CC) $(CFLAGS) $(DEBUG) $(TEST_DIR)/test_push.c -o $(OBJECT_DIR)/test_push.o
$(OBJECT_DIR)/test_swap.o:	$(TEST_DIR)/test_swap.c
	$(CC) $(CFLAGS) $(DEBUG) $(TEST_DIR)/test_swap.c -o $(OBJECT_DIR)/test_swap.o
$(OBJECT_DIR)/test_size.o:	$(TEST_DIR)/test_size.c
	$(CC) $(CFLAGS) $(DEBUG) $(TEST_DIR)/test_size.c -o $(OBJECT_DIR)/test_size.o
$(OBJECT_DIR)/test_top.o:	$(TEST_DIR)/test_top.c
	$(CC) $(CFLAGS) $(DEBUG) $(TEST_DIR)/test_top.c -o $(OBJECT_DIR)/test_top.o
$(OBJECT_DIR)/test_pop.o:	$(TEST_DIR)/test_pop.c
	$(CC) $(CFLAGS) $(DEBUG) $(TEST_DIR)/test_pop.c -o $(OBJECT_DIR)/test_pop.o
$(OBJECT_DIR)/test01.o:	test01.c
	$(CC) $(CFLAGS) $(DEBUG) test01.c -o $(OBJECT_DIR)/test01.o

#
# Unity test harness
#
unity_test_harness: unitytest.exe

unitytest.exe:	libstack.a $(OBJECT_DIR)/unity.o $(OBJECT_DIR)/unitytest.o
	$(CC) -o unitytest.exe $(OBJECT_DIR)/unity.o $(OBJECT_DIR)/unitytest.o -L. -lstack 
$(OBJECT_DIR)/unity.o:	unity/unity.c
	$(CC) $(CFLAGS) -I unity/ unity/unity.c -o $(OBJECT_DIR)/unity.o
$(OBJECT_DIR)/unitytest.o:	unitytest.c
	$(CC) $(CFLAGS) -I unity/ unitytest.c -o $(OBJECT_DIR)/unitytest.o

#
# This is the "check" target: Test harness is in stack_check.ts file and 
# this is converted by "check" into a C file which is linked to give another
# executable. 
# 
# NOTE: This will not build if you have the Profiling enabled as the libstack.a 
# contains gcov 
#
test_harness: libstack.a $(TEST_DIR)/stack_check.ts
ifndef CHECK_FOR_CHK
	@echo "** checkmk command not found"
else
	$(CHK) $(TEST_DIR)/stack_check.ts > stack_check.c
	$(CC) -o stack_check.exe stack_check.c -static -L. -lcheck -lstack 
endif

#
# Code checking target
#
splint-it:
	$(CODE_CHECK) $(CODE_CHECK_ARGS) $(SRC_DIR)/main.c
	$(CODE_CHECK) $(CODE_CHECK_ARGS) $(SRC_DIR)/trap.c   
#	$(CODE_CHECK) $(CODE_CHECK_ARGS) test01.c
	$(CODE_CHECK) $(CODE_CHECK_ARGS) $(SRC_DIR)/stack.c     

clean:
ifeq ($(IS_CYGWIN),CYGWIN)
	$(RM) stack.exe stack_check.exe unitytest.exe libstack.a gmon.out core
	$(RM) $(OBJECT_DIR)/*.o *.gcno *.gcda
else
	@if exist stack.exe del /Q /F stack.exe
	@if exist stack_check.exe del /Q /F stack_check.exe
	@if exist unitytest.exe del /Q /F unitytest.exe
	@if exist libstack.a del /Q /F libstack.a
	@if exist gmon.out del /Q /F gmon.out
	@if exist core del /Q /F core
	@if exist $(subst /,\,$(OBJECT_DIR))\*.o del /Q /F $(subst /,\,$(OBJECT_DIR))\*.o
	@if exist *.gcno del /Q /F *.gcno
	@if exist *.gcda del /Q /F *.gcda
endif

#
# Fin
#

