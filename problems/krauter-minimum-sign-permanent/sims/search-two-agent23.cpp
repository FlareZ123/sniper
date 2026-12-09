#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;using I=__int128_t;using U=uint64_t;using L=int64_t;
I parse(string s){I x=0;int z=s[0]=='-';for(int i=z;i<(int)s.size();i++){assert(s[i]>='0'&&s[i]<='9');x=x*10+s[i]-'0';}return z?-x:x;}
string fmt(I x){bool neg=x<0;if(neg)x=-x;string s;do{s+=char('0'+x%10);x/=10;}while(x);if(neg)s+='-';reverse(s.begin(),s.end());return s;}
I gcd128(I a,I b){if(a<0)a=-a;if(b<0)b=-b;while(b){I t=a%b;a=b;b=t;}return a;}
int expd(int n){int h=0;for(int m=n+1;m>1;m>>=1)h++;return n-h;}
struct Slot {U key;uint32_t mask,epoch;};
inline U hash64(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
int main(int argc,char**argv){if(argc!=6){cerr<<"usage n cofactor_file seed trials output\n";return 1;}int n=stoi(argv[1]);assert(n>=4&&n<=46);string file=argv[2],out=argv[5];U seed=stoull(argv[3]),trials=stoull(argv[4]);I target=I(1)<<(expd(n)-expd(n-2));vector<vector<I>> C(n,vector<I>(n));ifstream f(file);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){string s;assert(f>>s);C[i][j]=C[j][i]=parse(s);}string extra;assert(!(f>>extra));vector<string>A;{ifstream b(file+".base");string s;while(b>>s){assert((int)s.size()==n);A.push_back(s);}assert((int)A.size()==n-2);}int l=(n-1)/2,r=n-1-l;uint32_t nl=1u<<l,nr=1u<<r,hs=nl*2;atomic<bool>found(false);atomic<U>done(0),valid(0);auto start=chrono::steady_clock::now();
#pragma omp parallel
 {int tid=omp_get_thread_num(),nt=omp_get_num_threads();mt19937_64 rng(seed+0x9e3779b97f4a7c15ULL*tid);vector<Slot> tab(hs);vector<U> ls(nl),rs(nr);uint32_t epoch=0;vector<int>x(n),y(n);vector<I>b(n);vector<U> c(n);
 for(U trial=tid;trial<trials&&!found.load(memory_order_relaxed);trial+=nt){U mask=rng();x[0]=1;for(int i=1;i<n;i++)x[i]=(mask>>(i-1)&1)?1:-1;I sm=0,g=0;for(int j=0;j<n;j++){I a=0;for(int i=0;i<n;i++)a+=x[i]*C[i][j];b[j]=a;sm+=a;g=gcd128(g,a);}if(!g||target%g||((sm-target)%(2*g)!=0&&(sm+target)%(2*g)!=0)){done++;continue;}valid++;I goal[2]={(sm-target)/(2*g),(sm+target)/(2*g)};bool ok[2]={(sm-target)%(2*g)==0,(sm+target)%(2*g)==0};for(int j=0;j<n;j++)c[j]=(U)(b[j]/g);epoch++;if(!epoch){for(auto&s:tab)s.epoch=0;epoch=1;}ls[0]=0;
 for(uint32_t m=1;m<nl;m++){uint32_t bit=__builtin_ctz(m);ls[m]=ls[m&(m-1)]+c[1+bit];}
 for(uint32_t m=0;m<nl;m++){U key=ls[m];uint32_t h=hash64(key)&(hs-1);while(tab[h].epoch==epoch&&tab[h].key!=key)h=(h+1)&(hs-1);if(tab[h].epoch!=epoch)tab[h]={key,m,epoch};}
 rs[0]=0;for(uint32_t m=0;m<nr&&!found.load(memory_order_relaxed);m++){if(m){uint32_t bit=__builtin_ctz(m);rs[m]=rs[m&(m-1)]+c[1+l+bit];}for(int sign=0;sign<2;sign++)if(ok[sign]){U key=(U)goal[sign]-rs[m];uint32_t h=hash64(key)&(hs-1);while(tab[h].epoch==epoch){if(tab[h].key==key){uint32_t a=tab[h].mask;y[0]=1;for(int j=0;j<l;j++)y[j+1]=(a>>j&1)?-1:1;for(int j=0;j<r;j++)y[j+1+l]=(m>>j&1)?-1:1;I exact=0;for(int j=0;j<n;j++)exact+=y[j]*b[j];if(exact==target||exact==-target){bool want=false;if(found.compare_exchange_strong(want,true)){ofstream w(out);for(auto&s:A)w<<s<<"\n";for(int a:x)w<<(a==1?'+':'-');w<<"\n";for(int a:y)w<<(a==1?'+':'-');w<<"\n";cerr<<"FOUND trial="<<trial<<" normalized="<<fmt(exact)<<" permanent="<<fmt(exact*(I(1)<<expd(n-2)))<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}break;} }h=(h+1)&(hs-1);}if(found)break;}}
 U k=++done;if(k%1000==0)cerr<<"trials="<<k<<" valid="<<valid<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 }
 }
 cerr<<"done="<<done<<" valid="<<valid<<" found="<<found<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";return found?0:2;}
