// Exact restricted-model exhaustion. C++17, standard library plus GCC bit ops.
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;using V=vector<int>;
constexpr int Q=127,N=5040*128;
int L[Q],rotID[5040][8],rotX[5040][8];
vector<U>P;unordered_map<U,int> pid;
vector<array<int,2>> nextMixed[8];
U norm(U s,int &x){x=s&7;U q=0;for(int j=0;j<8;j++)q|=((s>>(3*j)&7)^x)<<(3*j);return q;}
U rotateP(U s,int k){k*=3;return k?((s>>k)|((s&((1u<<k)-1))<<(24-k))):s;}
void init(){
 V a{0,1,2,3,4,5,6,7};
 do{U s=0;for(int j=0;j<8;j++)s|=(U)a[j]<<(3*j);pid[s]=P.size();P.push_back(s);}
 while(next_permutation(a.begin()+1,a.end()));
 assert(P.size()==5040);
 for(int i=0;i<5040;i++)for(int k=0;k<8;k++){int x;U s=norm(rotateP(P[i],k),x);rotID[i][k]=pid.at(s);rotX[i][k]=x;}
 for(int d=0;d<8;d++){
  nextMixed[d].assign(N,{-1,-1});
  for(int i=0;i<5040;i++)for(int zz=1;zz<128;zz++){
   int z=zz<<1,used=0,off=0;U q=0;bool ok=true;
   for(int j=1;j<8;j++){
    int v=(P[i]>>(3*j)&7)^((z>>j&1)?d:0);
    if(used>>v&1){ok=false;break;}used|=1<<v;
    if(j==1)off=v;q|=(v^off)<<(3*(j-1));
   }
   if(!ok)continue;
   q|=(__builtin_ctz(255^used)^off)<<21;
   int ii=pid.at(q);
   for(int t=0;t<2;t++){int zn=(z>>1)|(t<<7);if(zn&1)zn^=255;zn>>=1;if(zn)nextMixed[d][i*128+zz][t]=ii*128+zn;}
  }
 }
}
int mixed(){
 V S;S.reserve(N);for(int i=0;i<N;i++)if(i%128)S.push_back(i);
 vector<int> seen(N,-1);int h=0;
 for(;h<Q&&!S.empty();h++){
  int d=L[h]^L[(h+Q-1)%Q];V T;
  for(int s:S)for(int t:nextMixed[d][s])if(t>=0&&seen[t]!=h){seen[t]=h;T.push_back(t);}
  S.swap(T);
 }
 if(!S.empty())return -1;return h;
}
struct Edge{short dest;unsigned char d,x,b;};
vector<vector<Edge>> edges(Q*5040);
long long enodes=0,ecount=0,snodes=0;int maxdur=0,starth,startid;
bool too_long=false;
void gen(int h,int id,int d,U S){
 enodes++;int zmask=S>>24;
 if(d&&(!zmask||zmask==255)){
  int x;U t=norm(S&0xffffff,x);
  edges[h*5040+id].push_back({(short)pid.at(t),(unsigned char)d,(unsigned char)x,(unsigned char)(zmask==255)});
  ecount++;maxdur=max(maxdur,d);return;
 }
 if(d>=Q){too_long=true;return;}
 int l=L[(h+d)%Q],used=0;
 for(int j=1;j<8;j++){
  int u=S>>(3*j)&7,z=S>>(24+j)&1,v=u^(z?l:0);
  if(used>>v&1)return;used|=1<<v;
 }
 int v=__builtin_ctz(255^used);
 for(int z=(d==0?1:0);z<=1;z++){
  int u=v^(z?l:0);
  U T=((S&0xffffff)>>3)|((U)u<<21)|((S&0xfe000000)>>1)|((U)z<<31);
  gen(h,id,d+1,T);
 }
}
bool search(int h,int id,int x,int b){
 snodes++;int left=starth+Q-h,r=left%8;
 if(rotID[id][r]==startid&&(x^rotX[id][r])==0&&b==0)return true;
 for(int j=0;j<left;j++){
  int r=j%8,ii=rotID[id][r],xx=x^rotX[id][r];
  for(const Edge&e:edges[((h+j)%Q)*5040+ii]){
   if(j+e.d>left)continue;
   if(search(h+j+e.d,e.dest,xx^e.x,b^e.b))return true;
  }
 }
 return false;
}
int main(int argc,char**argv){
 if(argc!=2)return 2;init();ifstream in(argv[1]);
 int rows[3],ci=0,maxext=0,allmaxdur=0;long long alle=0,allnodes=0;
 vector<array<int,Q>> cases;
 while(in>>rows[0]>>rows[1]>>rows[2]){array<int,Q> a;for(int j=0;j<Q;j++){if(!(in>>a[j]))return 2;assert(0<=a[j]&&a[j]<8);}cases.push_back(a);}
 assert(cases.size()==93);
 for(int stride:{1,3,5,7,9,11,13,15,19,21,23,27,29,31,43,47,55,63})for(auto&a:cases){
  for(int j=0;j<Q;j++)L[j]=a[(j*stride)%Q];
  int ext=mixed();if(ext<0){cout<<"mixed survivor case "<<ci<<"\n";return 1;}maxext=max(maxext,ext);
  for(auto&v:edges)v.clear();enodes=ecount=0;maxdur=0;too_long=false;
  for(int h=0;h<Q;h++)for(int i=0;i<5040;i++)gen(h,i,0,P[i]);
  if(too_long){cout<<"long excursion case "<<ci<<"\n";return 1;}
  snodes=0;
  for(int h=0;h<Q;h++)for(int i=0;i<5040;i++)for(auto&e:edges[h*5040+i]){
   starth=h;startid=i;
   if(search(h+e.d,e.dest,e.x,e.b)){cout<<"cycle case "<<ci<<"\n";return 1;}
  }
  alle+=ecount;allnodes+=enodes;allmaxdur=max(allmaxdur,maxdur);ci++;
 }
 assert(ci==1674);
 cout<<"NO CYCLE in "<<ci<<" projection/generator pairs; mixed extinction <= "<<maxext
     <<"; excursion max duration "<<allmaxdur<<"; "<<alle<<" excursion edges, "<<allnodes<<" generator nodes\n";
}
