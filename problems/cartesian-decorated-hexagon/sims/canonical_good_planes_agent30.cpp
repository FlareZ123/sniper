#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Mask=uint16_t;
using U32=uint32_t;
constexpr unsigned FULL=65535;
vector<Mask> tab[32][32];
vector<U32> allplanes;
int p4(int n){return 1<<(2*n);}
int pop(unsigned x){return __builtin_popcount(x);}
void prepare(){
 vector<int> row;for(int x=0;x<32;x++)if(pop(x)==2||pop(x)==3)row.push_back(x);
 for(int a:row)for(int b:row)for(int c:row)for(int d:row)for(int e:row){
  int R[5]={a,b,c,d,e},C[5]={};for(int i=0;i<5;i++)for(int j=0;j<5;j++)C[j]|=((R[i]>>j)&1)<<i;
  if(any_of(C,C+5,[](int m){return pop(m)<2||pop(m)>3;}))continue;
  int m=0,dm[5]={};for(int i=0;i<5;i++)for(int j=0;j<5;j++)if((pop(R[i])==3)==(pop(C[j])==3)&&bool((R[i]>>j)&1)==(pop(R[i])==3)){dm[i]|=1<<j;++m;}
  if(m!=9)continue;bool ok=true;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)if(pop(dm[i]&dm[j])>=2)ok=false;if(!ok)continue;
  Mask inside=0;for(int i=1;i<5;i++)for(int j=1;j<5;j++)inside|=Mask((R[i]>>j)&1)<<(4*(i-1)+j-1);
  tab[R[0]][C[0]].push_back(inside);allplanes.push_back(a|(b<<5)|(c<<10)|(d<<15)|(e<<20));
 }
 assert(allplanes.size()==43200);for(auto &ts:tab)for(auto &v:ts){sort(v.begin(),v.end());assert(unique(v.begin(),v.end())==v.end());}
}
// f[d][base4 index] for nonzero words of length d.  Symbols 0..3 here encode original 1..4.
vector<vector<int>> f;
int val(const vector<int>& a){int v=0,d=0;for(int t:a)if(t){v=4*v+(t-1);++d;}return f[d][v];}
int index(const vector<int>&a){int v=0;for(int t:a){assert(t>0);v=4*v+t-1;}return v;}
struct Constraint{array<int,16> var;const vector<Mask>* table;};
struct State{vector<signed char> v;vector<Mask> known,bits;};
struct CSP{
 int d,N;vector<Constraint> cs;vector<vector<pair<int,int>>> adj;uint64_t nodes=0,leaves=0,prunes=0,props=0;bool valid=true;
 CSP(int dd):d(dd),N(p4(d)),adj(N){
  for(int i=0;i<d;i++)for(int j=i+1;j<d;j++)for(int q=0;q<p4(d-2);q++){
   vector<int>a(d);int w=q;for(int pos=d-1;pos>=0;--pos)if(pos!=i&&pos!=j){a[pos]=w%4+1;w/=4;}
   int r=0,c=0;for(int u=0;u<5;u++){a[i]=0;a[j]=u;r|=val(a)<<u;a[i]=u;a[j]=0;c|=val(a)<<u;}
   auto &t=tab[r][c];if(t.empty()){valid=false;return;}
   Constraint cc;cc.table=&t;for(int u=1;u<5;u++)for(int v=1;v<5;v++){a[i]=u;a[j]=v;int p=4*(u-1)+v-1;cc.var[p]=index(a);adj[cc.var[p]].push_back({int(cs.size()),p});}cs.push_back(cc);
  }
 }
 void put(State& s,int v,int b,vector<int>& queue,vector<unsigned char>&inq){
  assert(s.v[v]==-1);s.v[v]=b;
  for(auto [ci,p]:adj[v]){s.known[ci]|=Mask(1)<<p;if(b)s.bits[ci]|=Mask(1)<<p;if(!inq[ci]){queue.push_back(ci);inq[ci]=1;}}
 }
 bool propagate(State&s, vector<int>queue,vector<unsigned char>inq){
  for(size_t h=0;h<queue.size();h++){
   int ci=queue[h];inq[ci]=0;const auto &cc=cs[ci];unsigned k=s.known[ci],b=s.bits[ci];unsigned any=0,all=FULL;int ct=0;
   for(Mask v:*cc.table)if((v&k)==b){any|=v;all&=v;++ct;}
   if(!ct){++prunes;return false;}
   unsigned force=(all|(~any&FULL))&~k;
   while(force){int p=__builtin_ctz(force);force&=force-1;int v=cc.var[p],b=(all>>p)&1;assert(s.v[v]==-1);put(s,v,b,queue,inq);++props;}
  }
  return true;
 }
 bool dfs(State s,const function<bool(const vector<signed char>&)>&visit){
  ++nodes;
  int best=-1,bestScore=-1;
  for(int v=0;v<N;v++)if(s.v[v]<0){int score=0;for(auto [ci,p]:adj[v])score+=pop(s.known[ci]);if(score>bestScore){bestScore=score;best=v;}}
  if(best<0){++leaves;return visit(s.v);}
  for(int b=0;b<2;b++){State t=s;vector<int>q;vector<unsigned char>inq(cs.size(),0);put(t,best,b,q,inq);if(propagate(t,move(q),move(inq))&&dfs(move(t),visit))return true;}
  return false;
 }
 bool run(const function<bool(const vector<signed char>&)>&visit){
  if(!valid)return false;State s{vector<signed char>(N,-1),vector<Mask>(cs.size()),vector<Mask>(cs.size())};vector<int>q(cs.size());iota(q.begin(),q.end(),0);if(!propagate(s,move(q),vector<unsigned char>(cs.size(),1)))return false;return dfs(move(s),visit);
 }
};
vector<U32> reps(){set<U32> seen;vector<U32>out;for(U32 m:allplanes){int row=m&31,col=0;for(int i=0;i<5;i++)col|=((m>>(5*i))&1)<<i;if(row!=col||seen.count(m))continue;out.push_back(m);array<int,5>p{0,1,2,3,4};do{for(int comp=0;comp<2;comp++)for(int tr=0;tr<2;tr++){U32 z=0;for(int i=0;i<5;i++)for(int j=0;j<5;j++){int ix=tr?5*p[j]+p[i]:5*p[i]+p[j];z|=U32(((m>>ix)&1)^comp)<<(5*i+j);}seen.insert(z);}}while(next_permutation(p.begin()+1,p.end()));}assert(out.size()==67&&seen.size()==4320);return out;}
void init(U32 m){f={{int(m&1)},{},{}};for(int i=1;i<5;i++)f[1].push_back((m>>i)&1);for(int i=1;i<5;i++)for(int j=1;j<5;j++)f[2].push_back((m>>(5*i+j))&1);}
int main(int argc,char**argv){prepare();auto rr=reps();int start=argc>1?atoi(argv[1]):0, end=argc>2?atoi(argv[2]):rr.size(),maxd=argc>3?atoi(argv[3]):4;uint64_t all3=0,rootFail=0,all4=0,nodes3=0,nodes4=0;
 for(int id=start;id<end;id++){U32 m=rr[id];init(m);CSP c(3);uint64_t ext=0,fail=0,nn=0;bool found=c.run([&](const vector<signed char>&v){++all3;f.resize(3);f.emplace_back(v.begin(),v.end());if(maxd==3)return false;CSP d4(4);if(!d4.valid){++fail;++rootFail;return false;}bool ok=d4.run([&](const vector<signed char>&w){++all4;cout<<"EXTENSION plane="<<m<<" cube=";for(int x:f[3])cout<<x;cout<<" dim4=";for(int x:w)cout<<x;cout<<endl;return true;});nn+=d4.nodes;nodes4+=d4.nodes;if(ok){++ext;return true;}return false;});nodes3+=c.nodes;cout<<"orbit "<<id<<" plane="<<m<<" cubes="<<c.leaves<<" dim4-rootfail="<<fail<<" dim4-nodes="<<nn<<" dim4-success="<<ext<<" d3-nodes="<<c.nodes<<endl;if(found){cout<<"FOUND"<<endl;break;}}
 cout<<"SUMMARY cubes="<<all3<<" rootfail="<<rootFail<<" dim4="<<all4<<" nodes3="<<nodes3<<" nodes4="<<nodes4<<endl;
}
