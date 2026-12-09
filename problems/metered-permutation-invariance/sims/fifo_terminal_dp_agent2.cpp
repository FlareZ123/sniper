#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std; using U=uint64_t; using P=array<int,12>; using H=array<U,13>;
struct State{U k,w;};
// Zero weight means empty; every occupied weight is positive.
struct Flat{vector<State> t;size_t count=0;
 static U hash(U k){k=(k^(k>>30))*0xbf58476d1ce4e5b9ULL;k=(k^(k>>27))*0x94d049bb133111ebULL;return k^(k>>31);}
 explicit Flat(size_t cap){size_t n=16;while(n<cap*2)n*=2;t.resize(n);}
 void insert(U k,U w){size_t i=hash(k)&(t.size()-1);while(t[i].w&&t[i].k!=k)i=(i+1)&(t.size()-1);if(!t[i].w){t[i].k=k;++count;}t[i].w+=w;}
 void add(U k,U w){if(count*10>=t.size()*7){vector<State> old;old.swap(t);t.resize(old.size()*2);count=0;for(auto& x:old)if(x.w)insert(x.k,x.w);}insert(k,w);}
 vector<State> finish(){vector<State> out;out.reserve(count);for(auto& x:t)if(x.w)out.push_back(x);vector<State>().swap(t);return out;}
};
int q;unsigned full;P start{};map<P,H> table;U nodes=0,trans=0;int shard=0,shards=1;int prefix_id=0;int splitdepth=4;
U pack(unsigned c,int mx,U queue){return c|(U(mx)<<q)|(queue<<(q+4));}unsigned cmask(U k){return k&full;}int mxval(U k){return (k>>q)&15;}U queueval(U k){return k>>(q+4);}
unsigned amask(U a,int k){unsigned b=0;for(int i=0;i<k;++i){b|=1u<<(a&15);a>>=4;}return b;}
U nwords(){U w=1;for(int j=1;j<q;++j)w*=q+1;return w;}
void printrow(const P& p,const H& h){for(int j=0;j<q;++j)cout<<p[j]<<' ';cout<<':';for(int l=1;l<=q;++l)cout<<' '<<h[l];cout<<'\n';}
vector<State> project(const vector<State>& states,int oldlen){Flat next(max<size_t>(8,states.size()/max(1,oldlen)));for(auto [k,w]:states)next.add(pack(cmask(k),mxval(k),queueval(k)>>4),w);return next.finish();}
void solve(int j,int prev,const vector<State>& states){
 if(j==splitdepth){if((prefix_id++%shards)!=shard)return;}
 ++nodes;
 int len=j-prev;
 vector<State> projected;const vector<State>* ps=&states;
 for(int a=prev;a<=j;++a){
  int keep=j-a;start[j]=a;
  if(a>prev){auto p=project(*ps,keep+1);projected.swap(p);ps=&projected;}
  if(j==q-1){H h{};for(auto [k,w]:*ps){unsigned c=full&~cmask(k);assert(c&&!(c&(c-1)));int cv=__builtin_ctz(c)+1,mx=mxval(k),last=0;unsigned vacant=full&~amask(queueval(k),keep);for(int l=1;l<=q;++l){if(vacant&(1u<<(l-1)))last=l;if(l>=mx)h[l]+=w*min(cv,last);}}
   assert(h[q]==nwords());table.emplace(start,h);continue;
  }
  Flat next(ps->size()*min(q-j,3));
  for(auto [key,w]:*ps){unsigned c=cmask(key);U queue=queueval(key);int mx=mxval(key);unsigned active=amask(queue,keep);
   for(int p=0;p<q;){unsigned cv=full&~c&(~0u<<p);if(!cv)break;unsigned bv=full&~active&(~0u<<p);assert(bv);int cc=__builtin_ctz(cv),bb=__builtin_ctz(bv),end=min(cc,bb);
    U nkey=pack(c|(1u<<cc),max(mx,bb+1),queue|(U(bb)<<(4*keep)));next.add(nkey,w*(end-p+1));p=end+1;++trans;}
  }
  auto ns=next.finish();solve(j+1,a,ns);
 }
}
int main(int argc,char**argv){q=argc>1?atoi(argv[1]):9;shard=argc>2?atoi(argv[2]):0;shards=argc>3?atoi(argv[3]):1;splitdepth=argc>4?atoi(argv[4]):4;assert(q>=2&&q<=12&&splitdepth<=q-1&&shard<shards);full=(1u<<q)-1;solve(0,0,{{0,1}});cerr<<"q="<<q<<" shard="<<shard<<"/"<<shards<<" schedules="<<table.size()<<" nodes="<<nodes<<" transitions="<<trans<<"\n";for(auto&[p,h]:table)printrow(p,h);}
