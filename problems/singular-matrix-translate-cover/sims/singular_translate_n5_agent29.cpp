#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <sstream>
#include <string>
#include <vector>
using namespace std;using M=uint32_t;
constexpr unsigned U=1u<<25;
vector<uint8_t> good(U);
vector<M> gl;
void enum_gl(unsigned k,M x,uint32_t span){if(k==5){assert(!good[x]);good[x]=1;gl.push_back(x);return;}for(unsigned v=1;v<32;v++)if(!(span&(1u<<v))){uint32_t s=span;for(uint32_t q=span;q;q&=q-1)s|=1u<<(__builtin_ctz(q)^v);enum_gl(k+1,x|(v<<(5*k)),s);}}
M lift(unsigned b,unsigned r,unsigned c){M a=r<<1;for(int i=0;i<4;i++){unsigned row=(b>>(4*i))&15;if(c&(1u<<i))row^=r;a|=((row<<1)|((c>>i)&1))<<(5*(i+1));}return a;}
vector<unsigned> readrow(const string& s){istringstream is(s);vector<unsigned>v;unsigned a;while(is>>a)v.push_back(a);return v;}
int main(int argc,char**argv){assert(argc>=3);gl.reserve(9999360);enum_gl(0,0,1);assert(gl.size()==9999360);mt19937 rng(91939414);shuffle(gl.begin(),gl.end(),rng);ifstream in(argv[1]);assert(in);unsigned a,b,c,d;int i=0,start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):1000000000;uint64_t total=0,checks=0,worst=0;unsigned worsti=0,worstc=0,worstr=0;while(in>>a>>b>>c>>d){if(i>=end)break;if(i<start){i++;continue;}array<unsigned,4>B={a,b,c,d};ifstream p(string(argv[2])+to_string(i)+".txt");assert(p);string l1,l2;getline(p,l1);getline(p,l2);auto cs=readrow(l1),rs=readrow(l2);assert(!cs.empty()&&!rs.empty());uint64_t n=0,localmax=0;for(unsigned cc:cs)for(unsigned rr:rs){assert(cc<65536&&rr<65536);array<M,4>A;for(int j=0;j<4;j++)A[j]=lift(B[j],(rr>>(4*j))&15,(cc>>(4*j))&15);unsigned count=0;bool found=false;M wit=0;for(M x:gl){++count;if(good[x^A[0]]&&good[x^A[1]]&&good[x^A[2]]&&good[x^A[3]]){found=true;wit=x;break;}}if(!found){cout<<"COUNTEREXAMPLE rep="<<i<<" c="<<cc<<" r="<<rr<<" shifts=";for(M a:A)cout<<a<<",";cout<<"\n";return 1;}assert(good[wit]&&good[wit^A[0]]&&good[wit^A[1]]&&good[wit^A[2]]&&good[wit^A[3]]);++n;++total;checks+=count;localmax=max(localmax,uint64_t(count));if(count>worst){worst=count;worsti=i;worstc=cc;worstr=rr;}}
 cout<<i<<" "<<cs.size()<<" "<<rs.size()<<" "<<n<<" "<<localmax<<"\n";++i;
 }
 cerr<<"PASS range="<<start<<".."<<i<<" total="<<total<<" checks="<<checks<<" max="<<worst<<" rep="<<worsti<<" c="<<worstc<<" r="<<worstr<<"\n";
}
