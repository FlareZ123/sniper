#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint32_t;constexpr int N=5,L=17,MAX=1<<L;
using State=array<Mask,N>;using Key=array<uint16_t,L>;
struct Hash{template<class C>size_t operator()(const C&a)const{size_t h=0x9e3779b97f4a7c15ULL;for(auto x:a)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
struct Bits{array<Mask,3> a{};int n=0;};
Bits bits(Mask x){Bits b;while(x){b.a[b.n++]=x&-x;x-=x&-x;}return b;}
array<Mask,3> pairs[MAX];
Mask owner[MAX];bool known[MAX],bad[MAX];
State X,Y;Mask ux,uy;
vector<Mask> F;
vector<Mask> endpoint;
vector<vector<vector<Mask>>> pure;
bool skip[2][N];
long long totalnodes,localnodes,totalpure,localpure,totalbeam,localbeam;
vector<Mask> failureF;
int limitnodes=20000;
int status(Mask x){if(bad[x])return -1;if(known[x])return 1;for(auto p:pairs[x])if(owner[p])return 1;return 0;}
bool add(Mask t){if(known[t])return false;if(bad[t])return true;for(auto p:pairs[t])if(owner[p])return false;for(auto p:pairs[t])owner[p]=t;bad[t]=true;F.push_back(t);return true;}
void pop(int n){while((int)F.size()>n){auto t=F.back();F.pop_back();bad[t]=false;for(auto p:pairs[t])owner[p]=0;}}
struct Path{bool rev=false;vector<State> s;vector<Mask> u;};
void unknown_add(vector<Mask>&u,Mask t){if(status(t)==0&&find(u.begin(),u.end(),t)==u.end())u.push_back(t);}
int gain(const State&s,const State&t){int g=0;for(int i=0;i<N;i++)g+=popcount(s[i]&t[i]);return g;}
int fixed(const State&s,const State&t){int g=0;for(int i=0;i<N;i++)g+=s[i]==t[i];return g;}
int sqgain(const State&s,const State&t){int g=0;for(int i=0;i<N;i++){int x=popcount(s[i]&t[i]);g+=x*x;}return g;}
struct Move{int j;Mask x,y;int w;};
// Direct path search. A path is a proof only after its full independent replay.
void direct_rec(State&s,const State&t,int i,int d,Path&cur,Path&best){
 if(d==3){if(s[i]!=t[i])abort();if(best.s.empty()||cur.u.size()<best.u.size())best=cur;return;}
 if(!best.s.empty()&&cur.u.size()>=best.u.size())return;
 auto aa=bits(s[i]&~t[i]),bb=bits(t[i]&~s[i]);array<Move,36>moves;int nm=0;
 for(int ai=0;ai<aa.n;ai++)for(int bi=0;bi<bb.n;bi++){
  Mask a=aa.a[ai],b=bb.a[bi],x=s[i]^a^b;int sx=status(x);if(sx<0)continue;
  for(int j=0;j<N;j++)if(j!=i&&(s[j]&b)&&!(s[j]&a)){
   Mask y=s[j]^a^b;int sy=status(y);if(sy<0)continue;
   if(nm>=36)abort();moves[nm++]={j,x,y,2-sx-sy};
  }
 }
 stable_sort(moves.begin(),moves.begin()+nm,[](auto&a,auto&b){return a.w<b.w;});
 for(int m=0;m<nm;m++){
  auto[j,x,y,w]=moves[m];auto ox=s[i],oy=s[j];int u=cur.u.size();unknown_add(cur.u,x);unknown_add(cur.u,y);
  if(best.s.empty()||cur.u.size()<best.u.size()){
   s[i]=x;s[j]=y;cur.s.push_back(s);direct_rec(s,t,i,d+1,cur,best);cur.s.pop_back();s[i]=ox;s[j]=oy;
  }
  cur.u.resize(u);if(!best.s.empty()&&best.u.size()==0)return;
 }
}
Path direct(){Path best;
 for(int rev=0;rev<2;rev++){
  State s=rev?Y:X;const State&t=rev?X:Y;Mask up=rev?uy:ux;
  for(int i=0;i<N;i++)if(!skip[rev][i]&&!(t[i]&~up)){
   Path cur;cur.rev=rev;direct_rec(s,t,i,0,cur,best);
   if(!best.s.empty()&&best.u.size()<=1)return best;
  }
 }
 return best;
}
struct Node{State s;int parent,g,score;};
Path beam(bool rev,int width,int depthmax,bool guaranteed,bool mono){
 const State&A=rev?Y:X,&B=rev?X:Y;vector<Node>nodes{{A,-1,0,0}};vector<int>front{0};unordered_set<State,Hash>seen{A};
 for(int depth=1;depth<=depthmax;depth++){
  vector<int>next;
  for(auto idx:front){State S=nodes[idx].s;int oldg=nodes[idx].g;
   for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
    auto aa=bits(S[i]&~S[j]),bb=bits(S[j]&~S[i]);
    for(int ai=0;ai<aa.n;ai++)for(int bi=0;bi<bb.n;bi++){
     Mask a=aa.a[ai],b=bb.a[bi],x=S[i]^a^b,y=S[j]^a^b;int sx=status(x),sy=status(y);
     if(sx<0||sy<0||(guaranteed&&(!sx||!sy)))continue;
     int g=oldg-popcount(S[i]&B[i])-popcount(S[j]&B[j])+popcount(x&B[i])+popcount(y&B[j]);if(mono&&g<=oldg)continue;
     State T=S;T[i]=x;T[j]=y;if(!seen.insert(T).second)continue;
     int k=nodes.size(),f=fixed(T,B);nodes.push_back({T,idx,g,100*g+sqgain(T,B)});
     if((f>0&&depth<=3*f)||g>=depth+3){Path p;p.rev=rev;while(nodes[k].parent>=0){p.s.push_back(nodes[k].s);for(auto t:nodes[k].s)unknown_add(p.u,t);k=nodes[k].parent;}reverse(p.s.begin(),p.s.end());return p;}
     next.push_back(k);
    }
   }
  }
  if(next.empty())return {};
  auto cmp=[&](int a,int b){return nodes[a].score>nodes[b].score||(nodes[a].score==nodes[b].score&&a<b);};
  if((int)next.size()>width){partial_sort(next.begin(),next.begin()+width,next.end(),cmp);next.resize(width);}else sort(next.begin(),next.end(),cmp);front=move(next);
 }
 return {};
}
// Independently reconstruct each row as sorted actual labels, each move as set differences.
vector<int> literal(Mask x){vector<int>v;for(int i=0;i<L;i++)if(x>>i&1)v.push_back(i);return v;}
vector<int> difference(const vector<int>&a,const vector<int>&b){vector<int>v;set_difference(a.begin(),a.end(),b.begin(),b.end(),back_inserter(v));return v;}
void replay(const Path&p){
 const State&T=p.rev?X:Y;State S=p.rev?Y:X;vector<Mask>u;
 for(auto&Z:p.s){vector<int>ch;for(int i=0;i<N;i++){
   if(popcount(Z[i])!=3||bad[Z[i]])abort();
   if(S[i]!=Z[i])ch.push_back(i);
   // Literal independent implication test, not pair-owner cache.
   bool good=known[Z[i]];auto z=literal(Z[i]);if(!good)for(auto f:F){auto ff=literal(f);if(z.size()-difference(z,ff).size()>=2){good=true;break;}}
   if(!good&&find(u.begin(),u.end(),Z[i])==u.end())u.push_back(Z[i]);
  }
  if(ch.size()!=2)abort();int i=ch[0],j=ch[1];auto a=literal(S[i]),b=literal(S[j]),x=literal(Z[i]),y=literal(Z[j]);auto v=difference(a,x),w=difference(b,y);
  if(v.size()!=1||w.size()!=1||difference(x,a)!=w||difference(y,b)!=v)abort();S=Z;
 }
 int g=0,f=0;for(int i=0;i<N;i++){auto a=literal(S[i]),b=literal(T[i]);g+=a.size()-difference(a,b).size();f+=a==b;}
 if(!((f>0&&(int)p.s.size()<=3*f)||g>=(int)p.s.size()+3))abort();
 auto v=p.u;sort(v.begin(),v.end());sort(u.begin(),u.end());if(v!=u)abort();
}
unordered_set<vector<Mask>,Hash> memo;
bool prove(){
 if(++localnodes>limitnodes){failureF=F;return false;}
 vector<Mask>key=F;sort(key.begin(),key.end());if(memo.contains(key))return true;
 Path p=direct();
 if(p.s.empty()){
  ++localbeam;
  for(int mode=0;mode<5&&p.s.empty();mode++)for(int rev=0;rev<2;rev++){
   p=beam(rev,mode==0?40:mode==1?100:mode==2?100:mode==3?400:1500,mode<3?6:9,mode<2,mode<4);
   if(!p.s.empty())break;
  }
 }
 if(p.s.empty()){failureF=F;return false;}
 replay(p);
 int nf=F.size();for(auto t:p.u){if(!add(t))abort();if(!prove()){pop(nf);return false;}pop(nf);}
 memo.insert(move(key));return true;
}
bool pureprove(int k){
 ++localpure;
 if(k==(int)pure.size())return prove();
 int nf=F.size();for(auto&c:pure[k]){
  bool ok=true;for(auto t:c)if(!add(t)){ok=false;break;}
  if(ok&&!pureprove(k+1)){pop(nf);return false;}pop(nf);
 }
 return true;
}
// If pure-source Lemmas 2/3 imply a cheap correction immediately, return true.
bool prepure(){
 pure.clear();for(int rev=0;rev<2;rev++){
  const State&A=rev?Y:X,&B=rev?X:Y;Mask up=rev?uy:ux,unionGood=0;bool good[N]{};
  for(int i=0;i<N;i++){
   bool p=true;for(int j=0;j<N;j++)if(i!=j&&(A[i]&A[j]))p=false;
   good[i]=p&&!(B[i]&~up);skip[rev][i]=good[i];
   if(good[i]){if(unionGood&B[i])return true;unionGood|=B[i];}
  }
  for(int i=0;i<N;i++)if(good[i]){
   for(int j=0;j<N;j++)if(popcount(A[j]&B[i])>=2)return true;
   vector<vector<Mask>>opts;auto aa=bits(A[i]&~unionGood);
   for(int q=0;q<aa.n;q++){
    Mask a=aa.a[q];vector<Mask>c;bool ok=true;int nf=F.size();
    for(int j=0;j<N;j++)if(auto y=A[j]&B[i]){
     Mask t=(A[j]^y)|a;if(!add(t)){ok=false;break;}c.push_back(t);
    }
    pop(nf);if(ok)opts.push_back(move(c));
   }
   if(opts.empty())return true;pure.push_back(move(opts));
  }
 }
 stable_sort(pure.begin(),pure.end(),[](auto&a,auto&b){return a.size()<b.size();});return false;
}
bool solve(const Key&k){
 X={};Y={};ux=uy=0;int l=0;
 for(auto z:k){if(!z)break;int x=z/32,y=z%32;for(int i=0;i<N;i++){if(x>>i&1)X[i]|=1u<<l;if(y>>i&1)Y[i]|=1u<<l;}l++;}
 endpoint.clear();for(int i=0;i<N;i++){
  if(popcount(X[i])!=3||popcount(Y[i])!=3||(X[i]&Y[i]))abort();
  ux|=X[i];uy|=Y[i];endpoint.push_back(X[i]);endpoint.push_back(Y[i]);known[X[i]]=known[Y[i]]=true;
 }
 localnodes=localpure=localbeam=0;memo.clear();failureF.clear();
 bool ans=prepure()||pureprove(0);
 if(!F.empty())abort();for(auto t:endpoint)known[t]=false;
 totalnodes+=localnodes;totalpure+=localpure;totalbeam+=localbeam;return ans;
}
int main(int argc,char**argv){
 if(argc<4){cerr<<"usage profiles.bin start stop [node_limit]\n";return 1;}
 if(argc>4)limitnodes=atoi(argv[4]);
 for(int i=0;i<L;i++)for(int j=i+1;j<L;j++)for(int k=j+1;k<L;k++){Mask a=1u<<i,b=1u<<j,c=1u<<k;pairs[a|b|c]={a|b,a|c,b|c};}
 ifstream in(argv[1],ios::binary);long long lo=atoll(argv[2]),hi=atoll(argv[3]);in.seekg(lo*sizeof(Key));Key k;long long pass=0,fail=0;
 auto start=chrono::steady_clock::now();for(long long i=lo;i<hi&&in.read(reinterpret_cast<char*>(k.data()),sizeof(k));i++){
  if(solve(k))pass++;else{fail++;cout<<"FAIL "<<i<<" X";for(auto x:X)cout<<" "<<x;cout<<" Y";for(auto y:Y)cout<<" "<<y;cout<<" F";for(auto f:failureF)cout<<" "<<f;cout<<" nodes "<<localnodes<<"\n";cout.flush();}
  if((i+1-lo)%1000==0)cerr<<"at "<<i+1<<" pass "<<pass<<" fail "<<fail<<" nodes "<<totalnodes<<" pure "<<totalpure<<" beam "<<totalbeam<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 }
 cerr<<"FINAL pass "<<pass<<" fail "<<fail<<" nodes "<<totalnodes<<" pure "<<totalpure<<" beam "<<totalbeam<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
