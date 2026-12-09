#pragma once
#include <cstdint>
#include <vector>
#include <fstream>
#include <string>
#include <stdexcept>
#include <cassert>
#include <algorithm>
using namespace std;
constexpr uint64_t H0=14695981039346656037ULL;
uint64_t hstep(uint64_t h,int c){return h*1099511628211ULL^(c+1);}
uint64_t mix(uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;x^=x>>31;return x;}
struct Table{
 vector<uint64_t> keys;vector<uint16_t> vals;size_t mask=0;uint64_t entries=0,collisions=0;
 void init(size_t count){size_t cap=2;while(cap*7/10<count)cap*=2;keys.resize(cap);vals.resize(cap);mask=cap-1;}
 void put(uint64_t k,uint16_t v){assert(v);size_t i=mix(k)&mask;while(vals[i]&&keys[i]!=k)i=(i+1)&mask;if(vals[i])++collisions;else ++entries;keys[i]=k;vals[i]=max(vals[i],v);}
 int get(uint64_t k)const{size_t i=mix(k)&mask;while(vals[i]&&keys[i]!=k)i=(i+1)&mask;if(!vals[i])throw runtime_error("Missing prefix hash");return vals[i];}
 void read(const string&name){ifstream in(name,ios::binary);if(!in)throw runtime_error("Missing table "+name);uint64_t h;uint16_t l;while(in.read(reinterpret_cast<char*>(&h),8)){if(!in.read(reinterpret_cast<char*>(&l),2))throw runtime_error("Truncated table "+name);put(h,l);}if(!in.eof())throw runtime_error("Read failure "+name);}
};
constexpr int MAXM=8;
int rr[]={0,1,3,7,15,33,67,145,291};
uint64_t counts[]={0,1,1,2,9,91,2027,96505,9567114};
Table tab[9];
void load_tables(){for(int m=1;m<=8;++m){tab[m].init(counts[m]);int parts=m==8?64:1;for(int p=0;p<parts;++p)tab[m].read("M"+to_string(m)+"-"+to_string(p)+".bin");if(tab[m].entries+tab[m].collisions!=counts[m])throw runtime_error("Table count mismatch");}}
uint64_t canonical_hash(const string&s,int start,int len,int dir){int a[24];fill(begin(a),end(a),-1);int k=0;uint64_t h=H0;for(int i=0,p=start;i<len;++i,p+=dir){int c=s[p]-'0';if(a[c]<0)a[c]=k++;h=hstep(h,a[c]);}return h;}
int completion_bound(const string&s,int m,int t,int side){int L=s.size(),v=t-1;int start=side?L-1:0,dir=side?-1:1;int f=tab[m].get(canonical_hash(s,start,v,dir));int g=tab[m].get(canonical_hash(s,start+(v-1)*dir,v,-dir));return max(f,t+g);}
int bound(const string&s,int m,int best,const int*a,const int*b,int& crude,int& refined){int L=s.size();bool al[9]={},bl[9]={};int au[9]={},bu[9]={};crude=0;refined=0;
 for(int i=0;i<=m;++i)for(int j=0;j<=m;++j)if(a[i]+b[j]<L){int ub=3*L+4+rr[i]+a[i]+rr[j]+b[j];crude=max(crude,ub);if(ub>best)al[i]=bl[j]=true;}
 if(crude<=best)return 0;
 for(int i=1;i<=m;++i){if(al[i])au[i]=completion_bound(s,i,a[i],0);if(bl[i])bu[i]=completion_bound(s,i,b[i],1);}
 for(int i=0;i<=m;++i)if(al[i])for(int j=0;j<=m;++j)if(bl[j]&&a[i]+b[j]<L)refined=max(refined,3*L+4+au[i]+bu[j]);
 return refined>best?2:1;
}
