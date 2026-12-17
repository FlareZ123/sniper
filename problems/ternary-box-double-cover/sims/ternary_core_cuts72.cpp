// Exact primitive-core screening through deficiency eight.
// Input: p r, then r ternary-encoded words, one projected skeleton per line.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
struct Word {unsigned a,b,c;};
Word decode(int t,int p){Word w{};for(int i=0;i<p;i++){int v=t%3;t/=3;(v==0?w.a:v==1?w.b:w.c)|=1u<<i;}assert(!t);return w;}
int ham(Word u,Word v,int d){return d-__builtin_popcount((u.a&v.a)|(u.b&v.b)|(u.c&v.c));}
Word third(Word u,Word v){return {(u.b&v.c)|(u.c&v.b),(u.a&v.c)|(u.c&v.a),(u.a&v.b)|(u.b&v.a)};}
bool rain(Word u,Word v,Word w){Word z=third(u,v);return ((z.a&w.a)|(z.b&w.b)|(z.c&w.c))!=0;}
bool isvalid(const vector<Word>& W,int p){int S=W.size();for(int i=0;i<S;i++){int sum=0;for(int j=0;j<S;j++)if(i!=j){int h=ham(W[i],W[j],p);if(!h)return false;sum+=1<<(p-h);}if(sum!=(1<<p))return false;}for(int i=0;i<S;i++)for(int j=0;j<i;j++)for(int k=0;k<j;k++)if(!rain(W[i],W[j],W[k]))return false;return true;}
int digit(Word w,int i){return (w.a>>i&1)?0:(w.b>>i&1)?1:2;}
int code(Word w,int d){int z=0;for(int i=d-1;i>=0;i--)z=z*3+digit(w,i);return z;}
// Necessary irreducibility condition from A116 universal cut completion:
// each colour class has >=2 words, and every two-class projection uses all
// remaining coordinates. Discard only proven decomposable presentations.
bool primitive_necessary(const vector<Word>& T,int d){
 for(int i=0;i<d;i++){
  array<int,3> n{};for(auto w:T)n[digit(w,i)]++;
  if(*min_element(n.begin(),n.end())<2)return false;
  for(int a=0;a<3;a++)for(int j=0;j<d;j++)if(i!=j){unsigned seen=0;for(auto w:T)if(digit(w,i)!=a)seen|=1u<<digit(w,j);if(__builtin_popcount(seen)<2)return false;}
 }
 return true;
}
int Nactive(const vector<Word>& T,int d,int f,int want){
 int N=0;for(unsigned F=0;F<(1u<<d);F++)if(__builtin_popcount(F)==f){
  vector<int> fixed;for(int i=0;i<d;i++)if(!(F>>i&1))fixed.push_back(i);
  int p=fixed.size(),Q=1;for(int i=0;i<p;i++)Q*=3;
  vector<unsigned char> occ(Q,0);
  for(auto w:T){vector<int> idx{0};int pow=1;for(int i:fixed){int a=digit(w,i),b=(a+1)%3,c=(a+2)%3;int n=idx.size();for(int j=0;j<n;j++){int z=idx[j];idx[j]=z+pow*b;idx.push_back(z+pow*c);}pow*=3;}for(int z:idx)occ[z]++;}
  for(int x:occ)N+=x==want;
 }
 return N;
}
struct Stat{uint64_t inputs=0,bip=0,cuts=0,valid=0,primitive=0,unique=0,nonpos=0;int minmargin=1000000000;};
int main(int argc,char**argv){
 int cap=argc>1?atoi(argv[1]):8;int p,r;map<pair<int,int>,Stat> stats;map<int,set<vector<int>>> seen;
 while(cin>>p>>r){auto &s=stats[{p,r}];s.inputs++;vector<Word> V;for(int i=0,t;i<r;i++){cin>>t;V.push_back(decode(t,p));}assert(isvalid(V,p));
  int Q=1;for(int i=0;i<p;i++)Q*=3;unsigned all=(1u<<r)-1;
  vector<tuple<int,int,Word>> edges;for(int i=0;i<r;i++)for(int j=0;j<i;j++)edges.emplace_back(i,j,third(V[i],V[j]));
  map<unsigned,vector<Word>> cuts;
  for(int z=0;z<Q;z++){
   Word w=decode(z,p);array<unsigned,32> adj{};
   for(auto [i,j,t]:edges)if(((t.a&w.a)|(t.b&w.b)|(t.c&w.c))==0){adj[i]|=1u<<j;adj[j]|=1u<<i;}
   // Bipartite BFS; connectivity follows from the circuit restriction lemma.
   unsigned A=1,B=0,front=1;bool side=0,ok=true;
   while(front){unsigned nb=0;for(unsigned b=front;b;b&=b-1)nb|=adj[__builtin_ctz(b)];if(nb&(side?B:A)){ok=false;break;}unsigned &other=side?A:B;front=nb&~other;other|=front;side=!side;}
   if(!ok)continue;
   assert((A|B)==all && !(A&B));s.bip++;
   // Independent direct parity coloring predicted by the odd-trifference theorem.
   for(int i=0;i<r;i++){int bit=i?((1+ham(V[i],V[0],p)+ham(V[i],w,p)+ham(V[0],w,p))&1):0;assert(bit==int(B>>i&1));}
   if(__builtin_popcount(A)<2||__builtin_popcount(B)<2)continue;
   cuts[A].push_back(w);
  }
  s.cuts+=cuts.size();
  for(auto &[A,Z]:cuts){int d=p+1,S=r+Z.size(),k=S-d-2;if(Z.size()<2||k>cap)continue;
   vector<Word> T;for(int i=0;i<r;i++){auto w=V[i];(A>>i&1?w.a:w.b)|=1u<<p;T.push_back(w);}for(auto w:Z){w.c|=1u<<p;T.push_back(w);}
   if(!isvalid(T,d))continue;s.valid++;
   if(!primitive_necessary(T,d))continue;s.primitive++;
   vector<int> key;for(auto w:T)key.push_back(code(w,d));sort(key.begin(),key.end());if(!seen[d].insert(key).second)continue;s.unique++;
   int L3=0;for(int i=0;i<S;i++)for(int j=0;j<i;j++){int h=ham(T[i],T[j],d);L3+=h*(1<<(d-h));}assert(L3%3==0);
   int M=3*S*(1<<(d-1))-L3;
   if(M<=0)M+=6*Nactive(T,d,3,6);
   if(M<=0)M+=24*Nactive(T,d,4,9);
   s.minmargin=min(s.minmargin,M);
   if(M<=0){s.nonpos++;cout<<"NONPOS d="<<d<<" S="<<S<<" k="<<k<<" margin="<<M<<" words";for(int t:key)cout<<" "<<t;cout<<endl;}
  }
 }
 for(auto &[key,s]:stats){auto [p,r]=key;cout<<"p="<<p<<" r="<<r<<" inputs="<<s.inputs<<" bip="<<s.bip<<" cuts="<<s.cuts<<" valid="<<s.valid<<" primitive="<<s.primitive<<" unique="<<s.unique<<" nonpos="<<s.nonpos<<" minmargin="<<s.minmargin<<" denom="<<(3<<(p+1))<<endl;}
}
