### 1. ASSIGNING VARIABLES ###
#this is a comment!
## -- CREATING VARIABLES -- ##
x <- 10
y <- x-2

## -- DELETING VARIABLES -- ##
rm(x)
rm(y)

## -- LOGICAL OPERATOR -- ##
x <- 78
x < 80  #is x less than 80?
x >= 68 #is x bigger or equal to 68?

y <- 87
y == x  #is y equals to x?
y != x  #is y not equals to x?

#------------------------------------------------------------------------------#

### 2. DATA TYPES IN R ###
## -- 2.1 NUMERIC DATA -- ##
i <- 1000   #numeric value, INT   , however BY DEFAULT THIS WILL BE STORED AS DOUBLE
            #                       to explicitly store it as an INT, use '1000L'
            #                       the 'L' is used to indicated that it is an INT
r <- exp(2) #numeric value, DOUBLE, created using exponent function

class(i)    #function to check data type
class(r)

is.integer(i) #specifically checking whether this numeric value is an INT
is.double(r)  #specifically checking whether this numeric value is a DOUBLE

i <- as.integer(i) #CONVERTING TO INTEGER
r <- as.integer(r)
is.integer(i)
is.integer(r)

rm(i)
rm(r)

## -- 2.2 CHARS DATA -- ##
#you can think "c()" as "collection of" or "concatenate", 
#just like how string is just a collection or concatenation of characters

simple_string <- c("hello world!") #assigning a variable with STRING data
class(simple_string)               #checking if 'simple_string' is a character-type data

## -- 2.2 VECTOR DATA -- ##
# used to concatenate several values into an object, you can MAYBE think of it as
# an array object

#you can think "c()" as "collection of" or "concatenate", 
#just like how vector / array is just a collection or concatenation of values

my_vec1 <- c(1, 2, 3) #assigning numerical value from 1 to 3
my_vec2 <- 1:100      #assigning numerical value from 1 to 100
my_vec3 <- seq(from=1, to=100, by=2) #creating sequence starting from number '1' to '100'
                                     #incremented by '2'
my_vec4 <- seq(from=0, to=10, by=2)

#accessing element(s) inside an array
my_vec3[1] #accessing the first element of 'my_vec3' notice that index starts from 1!
my_vec3[c(48, 49, 50)] #accessing the 48th, 49th, and 50th data

#changing an element value
my_vec2[1] <- 1001

#deleting an element
my_vec2 <- my_vec2[-100] #deleting an element in the 100th position

#other ways to create a VECTOR:
my_day <- c("Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat") #array of strings
zeroes <- rep(0, 10)                       #repeating the number '0' ten times   

#generate random numbers
random_int_vec <- sample(1:100, 10)        #generate 10 random number from 1 to 100

#generate normal distribution
normal_distribution <- rnorm(50, 100, 100)
#1st argument -> jumlah data yang akan digenerate
#2nd argument -> rata-rata dari data yang digenerate, centered around this value
#3rd argument -> standar deviasi, the higher the value, the "flater" the bell curve appears
hist(normal_distribution) #serve datas in a histogram format

#summarizing a vector
summary(normal_distribution)
length(normal_distribution)
sum(normal_distribution)
min(normal_distribution)
max(normal_distribution)
mean(normal_distribution)

## -- 2.3 MATRICE DATA -- ##
# basically 2D array, ONLY ACCEPT NUMERICAL VALUE
my_mat <- matrix(my_vec3, nrow = 10, ncol = 5) #construct a 10x5 matrices (50 elements)
                                               #that take 'my_vec3' as an input
my_mat[6, 2] #accessing element located on row 6, col 2
my_mat[6,]   #accessing ALL ELEMENTS located on ROW 6
my_mat[,2]   #accessing ALL ELEMENTS located on COLUMN 2
my_mat2 <- my_mat[,c(1,2)] #generating new matrices from column 1 and 2 as input

## -- 2.4 DATAFRAME DATA -- ##
# basically 2D list (anything goes - like in python's list), ACCEPT MULTIPLE DATA STRUCTURE
cars <- mtcars
length(cars)
ncol(cars)
nrow(cars)
colnames(cars)
cars[,4]
car$hp

#------------------------------------------------------------------------------#