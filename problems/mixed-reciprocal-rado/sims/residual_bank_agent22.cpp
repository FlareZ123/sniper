#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fcntl.h>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <queue>
#include <string>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>
#include <vector>
using namespace std;using U=uint64_t;using W=__uint128_t;
struct MMap{int fd;size_t bytes;const U* p;MMap(string path){fd=open(path.c_str(),O_RDONLY);assert(fd>=0);struct stat st{};assert(!fstat(fd,&st));bytes=st.st_size;assert(bytes%8==0);void*v=mmap(nullptr,bytes,PROT_READ,MAP_PRIVATE,fd,0);assert(v!=MAP_FAILED);p=(const U*)v;}~MMap(){munmap((void*)p,bytes);close(fd);}};
struct Stream{const U *it,*end;U scale,shift;U value()const{return *it*scale-shift;}};
struct Item{U value;size_t index;bool operator>(const Item&o)const{return value>o.value;}};
string path(string dir,int b){return dir+"/bank-"+to_string(b)+".bin";}
void put(ofstream&f,U x){f.write((char*)&x,8);}
void step(string dir,int b){MMap prev(path(dir,b));const U*p=prev.p;assert(*p++==U(b));U L=*p++;vector<pair<const U*,const U*>> A;for(int j=0;j<b;j++){U n=*p++;A.push_back({p,p+n});p+=n;}assert(p==prev.p+prev.bytes/8);W z=W(L/gcd(L,U(b)))*b;assert(z<=numeric_limits<U>::max());U M=z,scale=M/L,c=M/b;ofstream f(path(dir,b+1),ios::binary);put(f,b+1);put(f,M);U total=0;
 for(int j=0;j<=b;j++){vector<Stream> S;for(int h=0;h<=j;h++){int old=j-h;if(old>=b)continue;auto [first,last]=A[old];W ws=W(h)*c;if(ws>=M)continue;U shift=ws;const U*it=upper_bound(first,last,shift/scale);if(it<last)S.push_back({it,last,scale,shift});}
  U extra=c; if(j==0)S.push_back({&extra,&extra+1,1,0});priority_queue<Item,vector<Item>,greater<Item>> H;for(size_t i=0;i<S.size();i++)H.push({S[i].value(),i});auto pos=f.tellp();put(f,0);U count=0,last=0;vector<U> buf;buf.reserve(1<<15);
  while(!H.empty()){auto [v,i]=H.top();H.pop();assert(v>0);if(v!=last){assert(v>last);last=v;count++;buf.push_back(v);if(buf.size()==buf.capacity()){f.write((char*)buf.data(),8*buf.size());buf.clear();}}auto& s=S[i];if(++s.it<s.end)H.push({s.value(),i});}
  f.write((char*)buf.data(),8*buf.size());auto end=f.tellp();f.seekp(pos);put(f,count);f.seekp(end);total+=count;
 }assert(f);cerr<<b+1<<" L="<<M<<" distinct="<<total<<"\n";}
int main(int argc,char**argv){assert(argc==4);string dir=argv[1];int from=atoi(argv[2]),to=atoi(argv[3]);assert(from>=2&&to<=38&&from<=to);if(from==2){ofstream f(path(dir,2),ios::binary);for(U v:{2,1,1,1,0})put(f,v);}for(int b=from;b<to;b++)step(dir,b);}
