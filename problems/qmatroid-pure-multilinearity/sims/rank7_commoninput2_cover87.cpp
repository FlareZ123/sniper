#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <fstream>
#include <set>
#include <map>
#include <cmath>
using namespace std;
using U=uint64_t;
int M[256][256],I[256],Tr[256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
int pw(int a,int e){int r=1;while(e){if(e&1)r=M[r][a];a=M[a][a];e>>=1;}return r;}
int sm(int r,int v){return M[r][v&255] | (M[r][v>>8]<<8);}
vector<int> span(const vector<int>&B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}return S;}
vector<int> sorted(vector<int>x){sort(x.begin(),x.end());return x;}
vector<vector<int>> spaces(int n,int d){set<vector<int>>S{{0}};for(int k=0;k<d;k++){set<vector<int>>T;for(const auto&s:S)for(int b=1;b<(1<<n);b++)if(!binary_search(s.begin(),s.end(),b)){vector<int>v=s;for(int x:s)v.push_back(x^b);sort(v.begin(),v.end());T.insert(v);}S=move(T);}return {S.begin(),S.end()};}
vector<vector<int>> reps(int d){set<vector<int>>seen;vector<vector<int>>R;for(auto V:spaces(7,d-1)){vector<int>P;for(int v:V){P.push_back(2*v);P.push_back(2*v+1);}if(seen.count(P))continue;R.push_back(P);for(int z:P)if(z){vector<int>S;for(int v:P)S.push_back(M[I[z]][v]);seen.insert(sorted(S));}}return R;}
constexpr int WN=256,QN=16384;
struct Edge{int a,s,k;};
U bx(U x,int s){if(s&1)x=((x&0x5555555555555555ULL)<<1)|((x&0xAAAAAAAAAAAAAAAAULL)>>1);if(s&2)x=((x&0x3333333333333333ULL)<<2)|((x&0xCCCCCCCCCCCCCCCCULL)>>2);if(s&4)x=((x&0x0F0F0F0F0F0F0F0FULL)<<4)|((x&0xF0F0F0F0F0F0F0F0ULL)>>4);if(s&8)x=((x&0x00FF00FF00FF00FFULL)<<8)|((x&0xFF00FF00FF00FF00ULL)>>8);if(s&16)x=((x&0x0000FFFF0000FFFFULL)<<16)|((x&0xFFFF0000FFFF0000ULL)>>16);if(s&32)x=(x<<32)|(x>>32);return x;}
struct Mask{U m[4]={};bool any()const{return m[0]||m[1]||m[2]||m[3];}void set(int x){m[x>>6]|=1ULL<<(x&63);}Mask operator&(const Mask&x)const{Mask z;for(int i=0;i<4;i++)z.m[i]=m[i]&x.m[i];return z;}Mask shift(int x)const{Mask z;for(int i=0;i<4;i++)z.m[i]=bx(m[i^(x>>6)],x&63);return z;}int count()const{int n=0;for(U u:m)n+=__builtin_popcountll(u);return n;}};
struct Domain{int H,C;bool V[256]={};Mask good[256][256];Domain(int h,int c):H(h),C(c){int n=0;for(int t=0;t<256;t++)if((Tr[t]|(Tr[M[h][t]]<<1))==c){V[t]=true;n++;}assert(n==64&&c&&!V[0]);Mask base[256];for(int x=1;x<256;x++)for(int d=0;d<256;d++)if(!V[M[d][I[x]]])base[x].set(d);for(int r=2;r<256;r++)for(int x=0;x<256;x++)good[r][x]=base[x]&base[x^1]&base[x^r]&base[x^r^1];}};
struct Quot{int q[256],rep[64],adj[256];int A,B;Quot(int a,int b):A(a),B(b){auto E=span({1,a});fill(q,q+256,-1);int c=0;for(int x=0;x<256;x++)if(q[x]<0){rep[c]=x;for(int e:E){q[x^e]=c;adj[x^e]=(e==a||e==(a^1))?b:0;}c++;}assert(c==64);for(int x=0;x<256;x++)for(int y=0;y<256;y++){assert(q[x^y]==(q[x]^q[y]));assert(adj[x^y]==(adj[x]^adj[y]));}}int encode(int v){return q[v&255]|(((v>>8)^adj[v&255])<<6);}int decode(int x){return rep[x&63]|((x>>6)<<8);}};
struct Row{vector<U> bits;int count=0;};
struct Cover {
 vector<vector<int>> Ps,Ts,cover;vector<int> order;
 Cover(){Ps=reps(4);Ts=reps(3);assert(Ps.size()==791&&Ts.size()==381);for(int p:Ps[790])assert(pw(p,16)==p);map<vector<int>,int>idx;for(int i=0;i<381;i++)for(int x:Ts[i])if(x){vector<int>Q;for(int y:Ts[i])Q.push_back(M[y][I[x]]);idx[sorted(Q)]=i;}
  cover.resize(381);for(int i=0;i<790;i++){set<int>seen;auto&P=Ps[i];for(int x:P)if(x>1)for(int y:P)if(y&&y!=1&&y!=x&&y!=(x^1)){auto X=sorted(span({1,x,y}));if(!idx.count(X)){cerr<<"MISS "<<i<<" "<<x<<" "<<y<<" ";for(int z:X)cerr<<z<<",";cerr<<" idx "<<idx.size()<<endl;abort();}seen.insert(idx.at(X));}assert(!seen.empty());for(int j:seen)cover[j].push_back(i);}
  // Every four-space has a normalized prefix through 1. Scalar normalization
  // of such a prefix preserves the affine-coset operator constraints.
  bool hit[790]={},used[381]={};int total=0;for(int k=0;k<381;k++){int best=-1,n=-1;for(int j=0;j<381;j++)if(!used[j]){int cnt=0;for(int i:cover[j])cnt+=!hit[i];if(cnt>n){n=cnt;best=j;}}assert(best>=0);used[best]=true;order.push_back(best);for(int i:cover[best])if(!hit[i]){hit[i]=true;total++;}if(total==790){cerr<<"COVER "<<k+1<<endl;break;}}
  for(int j=0;j<381;j++)if(!used[j])order.push_back(j);assert(order.size()==381);
 }
};
struct Stat{U tops=0,ratio=0,prefix=0,first=0,second=0,remaining=0;};
struct Test {
 int A,B;Domain&dom;Quot Q;Row rows[256];vector<int> E;Stat &st;
 Test(int a,int b,Domain&dom,Stat&st):A(a),B(b),dom(dom),Q(a,b),E(span({1,a})),st(st){
  for(int r=2;r<256;r++){auto&row=rows[r];row.bits.resize(WN);int ra=M[r][A],rb=M[r][B];for(int q=0;q<64;q++){int f=Q.rep[q];Mask good=dom.good[r][f]&dom.good[r][f^A].shift(B)&dom.good[r][f^ra].shift(rb)&dom.good[r][f^A^ra].shift(B^rb);for(int j=0;j<4;j++)for(U u=good.m[j];u;u&=u-1){int c=(j<<6)|__builtin_ctzll(u);row.bits[c]|=1ULL<<q;row.count++;}}}
 }
 bool prefix(const vector<int>&T){st.prefix++;for(int p:T)for(int q:T)if(p&&q&&p!=q&&!rows[M[p][I[q]]].count)return false;
  int x=0,y=0;double best=1e100;vector<Edge>es;for(int p:T)if(p>1)for(int q:T)if(q&&q!=1&&q!=p&&q!=(p^1)){int V[8]={0,1,p,p^1,q,q^1,p^q,p^q^1};double score=log((double)rows[p].count);vector<Edge>trial;for(int s=1;s<4;s++)for(int t=0;t<4;t++)if(t<(t^s)){int r=M[V[t^4]][I[V[s]]];score+=log((double)rows[r].count);trial.push_back({t,s,r});}if(score<best){best=score;x=p;y=q;es=move(trial);}}
  assert(x&&y&&es.size()==6);sort(es.begin(),es.end(),[&](Edge x,Edge y){return rows[x.k].count<rows[y.k].count;});int S1=Q.encode(x),S2=Q.encode(sm(x,A|(B<<8)));auto &R=rows[x];int F[4]={};
  for(int w=0;w<WN;w++)for(U u=R.bits[w];u;u&=u-1){int f=(w<<6)|__builtin_ctzll(u);if(min({f,f^S1,f^S2,f^S1^S2})!=f)continue;st.first++;F[2]=F[3]=Q.decode(f);int off[6];for(int j=0;j<6;j++){auto e=es[j];off[j]=Q.encode(F[e.a]^sm(e.k,F[e.s]));}
   // Enumerate the smallest translated row, not all 2^14 candidates.
   auto &small=rows[es[0].k];for(int c=0;c<WN;c++)for(U v=small.bits[c];v;v&=v-1){int g=((c<<6)|__builtin_ctzll(v))^off[0];bool ok=true;for(int j=1;j<6;j++){int z=g^off[j];if(!(rows[es[j].k].bits[z>>6]>>(z&63)&1)){ok=false;break;}}if(ok){st.second++;return true;}}
  }return false;
 }
 void solve(Cover&C,ostream&out){bool live[790];fill(live,live+790,true);int n=790;for(int i=0;i<790;i++){auto&P=C.Ps[i];bool ok=true;for(int p:P)for(int q:P)if(p&&q&&p!=q&&!rows[M[p][I[q]]].count)ok=false;if(!ok){live[i]=false;n--;}}st.ratio+=n;
  for(int j:C.order){if(!n)break;bool useful=false;for(int i:C.cover[j])if(live[i]){useful=true;break;}if(!useful)continue;if(!prefix(C.Ts[j]))for(int i:C.cover[j])if(live[i]){live[i]=false;n--;}}
  if(n){st.remaining+=n;for(int i=0;i<790;i++)if(live[i])out<<"RESIDUAL "<<A<<" "<<B<<" "<<dom.H<<" "<<dom.C<<" "<<i<<"\n";out.flush();}
 }
};
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=0;a<256;a++){int x=a,t=0;for(int j=0;j<8;j++){t^=x;x=M[x][x];}assert(t==0||t==1);Tr[a]=t;}Cover C;auto Es=reps(2);assert(Es.size()==43&&Es[40][2]==188);vector<int>tops{2,6,8,12,24,32,46,188};int hlo=argc>1?atoi(argv[1]):0,hhi=argc>2?atoi(argv[2]):43,alo=argc>3?atoi(argv[3]):0,ahi=argc>4?atoi(argv[4]):8,blo=argc>5?atoi(argv[5]):1,bhi=argc>6?atoi(argv[6]):256;ofstream out(argc>7?argv[7]:"input2cover.wit");Stat all;for(int hi=hlo;hi<hhi;hi++){int h=Es[hi][2];for(int co=1;co<4;co++){if(hi==40&&co!=2)continue;Domain dom(h,co);Stat st;for(int ai=alo;ai<ahi;ai++)for(int b=blo;b<bhi;b++){int a=tops[ai];if(dom.V[M[b][I[a]]]||dom.V[M[b][I[a^1]]])continue;st.tops++;Test test(a,b,dom,st);test.solve(C,out);}cout<<"DOMAIN "<<hi<<" "<<h<<" "<<co<<" "<<st.tops<<" "<<st.ratio<<" "<<st.prefix<<" "<<st.first<<" "<<st.second<<" "<<st.remaining<<endl;all.tops+=st.tops;all.ratio+=st.ratio;all.prefix+=st.prefix;all.first+=st.first;all.second+=st.second;all.remaining+=st.remaining;}}cout<<"DONE "<<hlo<<" "<<hhi<<" "<<alo<<" "<<ahi<<" "<<blo<<" "<<bhi<<" "<<all.tops<<" "<<all.ratio<<" "<<all.prefix<<" "<<all.first<<" "<<all.second<<" "<<all.remaining<<endl;}
