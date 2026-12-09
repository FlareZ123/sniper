#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <algorithm>
#include <chrono>
using namespace std;
using Mask=uint32_t;
constexpr int Q=32,N=33,alpha=2;
int mul[Q][Q],inv[Q],tr[Q],fro[5][Q];
int beta,bits,goal,traceDim;
using Mat=array<int,4>; // [a,b;c,d]
vector<Mat> B;
Mat madd(Mat a,Mat b){for(int i=0;i<4;i++)a[i]^=b[i];return a;}
Mat mmul(Mat a,Mat b){return {mul[a[0]][b[0]]^mul[a[1]][b[2]],mul[a[0]][b[1]]^mul[a[1]][b[3]],mul[a[2]][b[0]]^mul[a[3]][b[2]],mul[a[2]][b[1]]^mul[a[3]][b[3]]};}
int det(Mat a){return mul[a[0]][a[3]]^mul[a[1]][a[2]];}
Mat mi(Mat a){int h=det(a);assert(h);return {mul[inv[h]][a[3]],mul[inv[h]][a[1]],mul[inv[h]][a[2]],mul[inv[h]][a[0]]};}
Mat mat(Mask z){Mat a{};for(int i=0;i<bits;i++)if(z>>i&1)a=madd(a,B[i]);return a;}
int smul(int w,int a){return mul[w>>5][a]*Q+mul[w&31][a];}
int line(int w){return (w&31)?mul[w>>5][inv[w&31]]+1:0;}
Mask em[N][1024];
struct Hit{uint16_t w;uint8_t t;};
vector<vector<Hit>> bymask;
struct State{
 array<Mask,18> piv{};
 array<Mask,1024> vec{};
 array<uint16_t,N> first{};
 array<uint8_t,N> count{};
 array<int8_t,N> owner{};
 int r=0,filled=0;
 State(){owner.fill(-1);}
 Mask red(Mask z)const{for(int j=bits-1;j>=0;j--)if((z>>j&1)&&piv[j])z^=piv[j];return z;}
 bool add(Mask z){
  Mask x=red(z);if(!x)return true;
  if(r==goal)return false;
  const int len=1<<r;
  for(int i=0;i<len;i++){
   Mask y=vec[i]^x;vec[len+i]=y;
   for(auto h:bymask[y]){
    int t=h.t,w=h.w,l=line(w),n=count[t];
    if(owner[l]>=0&&owner[l]!=t)return false;
    if(n==3)return false;
    if(n==0){first[t]=w;owner[l]=t;}
    else if(n==1){
     int a=first[t]; if(line(a)!=l)return false;
     int ra=(a&31)?mul[w&31][inv[a&31]]:mul[w>>5][inv[a>>5]];
     // valid ratios from the six possible ordered pairs in span(1,alpha)
     if(ra!=alpha&&ra!=(alpha^1)&&ra!=inv[alpha]&&ra!=inv[alpha^1]&&ra!=mul[alpha][inv[alpha^1]]&&ra!=mul[alpha^1][inv[alpha]])return false;
    }else if(line(first[t])!=l)return false;
    count[t]++;
    if(count[t]==3)filled++;
   }
  }
  // local intersection is a binary subspace; 2 nonzero hits impossible
  for(int t=0;t<N;t++)assert(count[t]!=2);
  int j=31-__builtin_clz(x);piv[j]=x;r++;
  return true;
 }
};
uint64_t nodes[19]{},full=0,goodMoment=0,noncommute=0;
int root=-1;uint64_t incidenceNoncommute=0;
void check(State const& s){
 assert(s.r==goal);assert(s.filled==N);
 full++;
 vector<Mask> ns;
 for(int i=0;i<bits;i++)if(!s.piv[i]){
  Mask x=1u<<i;
  for(int j=0;j<bits;j++)if(s.piv[j]&&__builtin_parity(s.piv[j]&x))x|=1u<<j;
  for(int j=0;j<bits;j++)assert(!__builtin_parity(s.piv[j]&x));
  ns.push_back(x);
 }
 assert(ns.size()==8);
 vector<Mat> cs(256);for(int i=1;i<256;i++){int j=__builtin_ctz(i);cs[i]=madd(cs[i^(1<<j)],mat(ns[j]));assert(det(cs[i]));}
 Mat c0=mi(cs[1]);vector<Mat> norm;for(int j=0;j<8;j++)norm.push_back(mmul(cs[1<<j],c0));
 bool commute=true;for(auto a:norm)for(auto b:norm)if(mmul(a,b)!=mmul(b,a))commute=false;
 if(!commute){incidenceNoncommute++;cout<<"INCIDENCE NONCOMMUTING "<<beta<<" basis";for(auto x:ns)cout<<" "<<x;cout<<endl;}
 // full split exterior moment. 4x4 mixed matrices, plus diagonal determinant.
 int dsum=0;for(int i=1;i<256;i++)dsum^=inv[det(cs[i])];if(dsum)return;
 for(int j=1;j<5;j++){
  int acc[16]{};for(int i=1;i<256;i++){Mat c=mi(cs[i]);for(int a=0;a<4;a++)for(int b=0;b<4;b++)acc[4*a+b]^=mul[c[a]][fro[j][c[b]]];}
  int delta=mul[beta^fro[j][beta]][inv[alpha^fro[j][alpha]]];
  for(int a=0;a<4;a++)for(int b=0;b<4;b++){int v=(a==0||a==3)&&(b==0||b==3)?delta:0;if(acc[4*a+b]!=v)return;}
 }
 goodMoment++;
 if(!commute)noncommute++;
 cout<<"survivor "<<beta<<" commute="<<commute<<" basis";for(auto x:ns)cout<<" "<<x;cout<<endl;
}
void dfs(State const& s){
 nodes[s.r]++;
 if(s.r==goal){check(s);return;}
 int t=-1;for(int i=0;i<N;i++)if(s.count[i]==1){t=i;break;}
 if(t>=0){int w=s.first[t];for(int c:{1,inv[alpha],inv[alpha^1]}){
   int g=smul(w,c); State z=s;
   if(z.add(em[t][g])&&z.add(em[t][smul(g,alpha)]))dfs(z);
  }return;}
 for(int i=0;i<N;i++)if(!s.count[i]){t=i;break;}
 if(t>=0){
  for(int w=1;w<1024;w++)if(s.owner[line(w)]<0){State z=s;if(z.add(em[t][w])&&z.add(em[t][smul(w,alpha)]))dfs(z);}
  return;
 }
 // All rank-one planes specified. Complete by quotient representatives.
 Mask used=0;for(int j=0;j<bits;j++)if(s.piv[j])used|=1u<<j;
 Mask free=((1u<<bits)-1)^used;
 for(Mask a=free;a;a=(a-1)&free){State z=s;if(z.add(a))dfs(z);}
}
int main(int argc,char**argv){
 if(argc<2)return 1;beta=atoi(argv[1]);if(argc>=3)root=atoi(argv[2]);
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){
  int c=0,x=a,y=b;while(y){if(y&1)c^=x;y>>=1;x<<=1;if(x&Q)x^=37;}mul[a][b]=c;
 }
 for(int a=0;a<Q;a++){
  for(int b=1;b<Q;b++)if(mul[a][b]==1)inv[a]=b;
  assert(!a||inv[a]);int x=a,t=0;for(int j=0;j<5;j++){fro[j][a]=x;t^=x;x=mul[x][x];}assert(x==a&&t<2);tr[a]=t;
 }
 for(int j=0;j<5;j++){int a=1<<j;B.push_back({a,0,0,a});B.push_back({0,a,0,0});B.push_back({0,0,a,0});}
 vector<int> span{0};for(int x=1;x<Q;x++){
  int v=0;for(int j=1;j<5;j++)v^=mul[mul[beta^fro[j][beta]][inv[alpha^fro[j][alpha]]]][fro[j][x]];
  if(v||find(span.begin(),span.end(),x)!=span.end())continue;
  B.push_back({0,0,0,x});int n=span.size();for(int i=0;i<n;i++)span.push_back(span[i]^x);
 }
 bits=B.size();goal=bits-8;traceDim=bits-15;assert(goal<=10);
 cerr<<"beta="<<beta<<" trace dimension="<<traceDim<<" bits="<<bits<<" goal="<<goal<<" root="<<root<<endl;
 bymask.resize(1u<<bits);
 for(int t=0;t<N;t++){
  int x=t?t-1:1,y=t?1:0;
  for(int w=1;w<1024;w++){
   Mask z=0;int u=w>>5,v=w&31;
   for(int i=0;i<bits;i++){
    auto c=B[i];int p=mul[c[0]][x]^mul[c[1]][y],q=mul[c[2]][x]^mul[c[3]][y];
    z|=Mask(tr[mul[u][p]^mul[v][q]])<<i;
   }
   assert(z);em[t][w]=z;for(auto h:bymask[z])assert(h.t!=t);bymask[z].push_back({uint16_t(w),uint8_t(t)});
  }
 }
 // t=e1. If generator w(e1)!=0, normalize second coordinate to zero;
 // otherwise scale to w=e2. This conjugation preserves alpha,beta and trace.
 for(int j=0;j<Q;j++)if(root<0||root==j){
  int w=j?j*Q:1;State s;
  if(s.add(em[0][w])&&s.add(em[0][smul(w,alpha)]))dfs(s);
  cerr<<"root="<<j<<" full="<<full<<" good="<<goodMoment<<" noncomm="<<noncommute<<" incidenceNoncommute="<<incidenceNoncommute<<" nodes";for(int k=0;k<=goal;k++)cerr<<" "<<nodes[k];cerr<<endl;
 }
 cout<<"DONE "<<beta<<" root="<<root<<" full="<<full<<" good="<<goodMoment<<" noncomm="<<noncommute<<" incidenceNoncommute="<<incidenceNoncommute<<endl;
 return incidenceNoncommute?2:0;
}
