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
#include <sstream>
#include <tuple>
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
struct Pair {Mask p,q,pq,full; bool valid=false;};
Mask ones(){Mask m;for(int j=0;j<4;j++)m.m[j]=~0ULL;return m;}
bool contains(Mask m,int x){return (m.m[x>>6]>>(x&63))&1;}
void clear(Mask&m,int x){m.m[x>>6]&=~(1ULL<<(x&63));}
struct Edge2 {int a,s,k;bool first;};
struct Search {
 int A,H,C; int q[256],rep[64],typ[256]; Pair R[256][64]; vector<int> E; vector<int> first[256]; U cases=0,firsts=0,seconds=0,leaves=0,nonscalar=0,covered=0,checked=0,open=0,prefixfirst=0;map<vector<int>,bool> cache; ostream&out;
 Search(int a,int h,int co,ostream&out):A(a),H(h),C(co),E(span({1,a})),out(out){
  int count=0;fill(q,q+256,-1);for(int x=0;x<256;x++)if(q[x]<0){rep[count]=x;for(int e:E)q[x^e]=count;count++;}assert(count==64);for(int x=0;x<256;x++)for(int y=0;y<256;y++)assert(q[x^y]==(q[x]^q[y]));
  for(int t=0;t<256;t++){int b=Tr[t]|(Tr[M[h][t]]<<1);typ[t]=(b==0?0:b==co?1:2);}
  for(int r=2;r<256;r++){
   auto S=span({1,a,r,M[a][r]}); bool in[256]={};for(int s:S)in[s]=true;
   vector<int>ts[3],full;for(int t=1;t<256;t++){int p=typ[t],q=typ[M[r][t]];if(p==1)full.push_back(t);if(p<2&&q<2&&(p||q))ts[(p|(q<<1))-1].push_back(t);}
   for(int f=0;f<64;f++){int x=rep[f];auto& row=R[r][f];if(in[x])continue;row.valid=true;row.p=row.q=row.pq=row.full=ones();for(int s:S){int z=x^s;for(int t:ts[0])clear(row.p,M[z][t]);for(int t:ts[1])clear(row.q,M[z][t]);for(int t:ts[2])clear(row.pq,M[z][t]);for(int t:full)clear(row.full,M[z][t]);}for(int j=0;j<4;j++)for(U u=row.full.m[j];u;u&=u-1){int c=(j<<6)|__builtin_ctzll(u);first[r].push_back(f|(c<<6));}}
  }
 }
 int encode(int x){return q[x&255]|((x>>8)<<6);}int decode(int x){return rep[x&63]|((x>>6)<<8);}
 bool prefix(const vector<int>&T){auto it=cache.find(T);if(it!=cache.end())return it->second;checked++;
  int x=0,y=0;double best=1e100;vector<Edge2> choice;
  // Nonzero c on T must be nonzero on at least one basis vector outside 1.
  for(int p:T)if(p>1)for(int q:T)if(q&&q!=1&&q!=p&&q!=(p^1)){
   int V[8]={0,1,p,p^1,q,q^1,p^q,p^q^1};double score=log(first[p].size()+1.);for(int j=1;j<4;j++)for(int t=0;t<4;t++)if(t<(t^j))score+=log(first[M[V[t^4]][I[V[j]]]].size()+1.);if(score<best){best=score;x=p;y=q;}}
  assert(x&&y);for(int swap=0;swap<2;swap++){
   int p=swap?y:x, q2=swap?x:y;int V[8]={0,1,p,p^1,q2,q2^1,p^q2,p^q2^1};vector<Edge2> es;for(int j=1;j<4;j++)for(int t=0;t<4;t++)if(t<(t^j))es.push_back({t,j,M[V[t^4]][I[V[j]]],j==1});sort(es.begin(),es.end(),[&](Edge2 x,Edge2 y){return x.first!=y.first?x.first>y.first:first[x.k].size()<first[y.k].size();});int S1=q[p],S2=q[M[p][A]];
   for(int z:first[p]){int f=z&63,c=z>>6;if(!c||min({f,f^S1,f^S2,f^S1^S2})!=f)continue;prefixfirst++;int F[4]={0,0,rep[f]|(c<<8),rep[f]|(c<<8)};int off[6],cp[6],cq[6];for(int j=0;j<6;j++){auto e=es[j];off[j]=q[(F[e.a]&255)^M[e.k][F[e.s]&255]];cp[j]=F[e.a]>>8;cq[j]=F[e.s]>>8;}
    for(int f2=0;f2<64;f2++){Mask valid=ones();for(int j=0;j<6&&valid.any();j++){auto&e=es[j];auto&row=R[e.k][f2^off[j]];if(!row.valid){valid=Mask{};break;}if(e.first){assert(cq[j]==0);valid=valid&row.full.shift(cp[j]);}else if(!contains(row.q,cq[j])){valid=Mask{};break;}else valid=valid&row.p.shift(cp[j])&row.pq.shift(cp[j]^cq[j]);}if(valid.any()){open++;cache[T]=true;return true;}}
   }
  }cache[T]=false;return false;
 }
 void dispatch(const vector<int>&P){set<vector<int>> ts;for(int x:P)if(x>1)for(int y:P)if(y&&y!=1&&y!=x&&y!=(x^1))ts.insert(sorted(span({1,x,y})));assert(ts.size()==7);int good=0;for(auto&T:ts)if(!prefix(T)){good++;if(good==2){covered++;return;}}solve(P);}
 void solve(const vector<int>&P){cases++;int p1=0,p2=0;double best=1e100;for(int x:P)if(x>1)for(int y:P)if(y&&y!=1&&y!=x&&y!=(x^1)){
  vector<int>B{1,x,y};auto V=span(B);double score=log(first[x].size()+1.);for(int s=1;s<4;s++)for(int t=0;t<4;t++)if(t<(t^s))score+=log(first[M[V[t^4]][I[V[s]]]].size()+1.);if(score<best){best=score;p1=x;p2=y;}}
  vector<int>B{1,p1,p2};auto W=span(B);for(int x:P)if(find(W.begin(),W.end(),x)==W.end()){B.push_back(x);break;}assert(B.size()==4);auto V=span(B);assert(sorted(V)==P);vector<Edge2>es[4];for(int d=2;d<4;d++)for(int s=1;s<(1<<d);s++)for(int t=0;t<(1<<d);t++)if(t<(t^s))es[d].push_back({t,s,M[V[t^(1<<d)]][I[V[s]]],s==1});for(int d=2;d<4;d++)sort(es[d].begin(),es[d].end(),[&](Edge2 x,Edge2 y){return x.first!=y.first?x.first>y.first:first[x.k].size()<first[y.k].size();});
  int F[16]={};int S1=q[p1],S2=q[M[p1][A]];
  auto dfs=[&](auto&&self,int d)->void{
   int foff[28],cp[28],cq[28];int m=0;for(auto e:es[d]){foff[m]=q[(F[e.a]&255)^M[e.k][F[e.s]&255]];cp[m]=F[e.a]>>8;cq[m]=F[e.s]>>8;m++;}
   for(int f=0;f<64;f++){
    Mask valid=ones();for(int j=0;j<m&&valid.any();j++){auto&e=es[d][j];auto&row=R[e.k][f^foff[j]];if(!row.valid){valid=Mask{};break;}if(e.first){assert(cq[j]==0);valid=valid&row.full.shift(cp[j]);}else if(!contains(row.q,cq[j])){valid=Mask{};break;}else{valid=valid&row.p.shift(cp[j])&row.pq.shift(cp[j]^cq[j]);}}
    for(int j=0;j<4;j++)for(U u=valid.m[j];u;u&=u-1){int c=(j<<6)|__builtin_ctzll(u);int x=rep[f]|(c<<8);if(d==2)seconds++;else{leaves++;if((F[2]>>8)||(F[4]>>8)||c){nonscalar++;out<<"WIT "<<A<<" "<<H<<" "<<C<<" P";for(int p:B)out<<" "<<p;out<<" F "<<F[2]<<" "<<F[4]<<" "<<x<<"\n";}continue;}for(int k=0;k<(1<<d);k++)F[k^(1<<d)]=F[k]^x;self(self,d+1);}
   }
  };
  for(int x:first[p1]){int f=x&63;if(min({f,f^S1,f^S2,f^S1^S2})!=f)continue;firsts++;F[2]=F[3]=decode(x);dfs(dfs,2);}
 }
};
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=0;a<256;a++){int x=a,t=0;for(int j=0;j<8;j++){t^=x;x=M[x][x];}assert(t==0||t==1);Tr[a]=t;}auto Ps=reps(4);assert(Ps.size()==791);for(int p:Ps[790])assert(pw(p,16)==p);vector<int>tops{2,6,8,12,24,32,46,188};if(argc>1&&string(argv[1])=="cases"){
 auto Es=reps(2);assert(Es.size()==43);ifstream in(argv[2]);assert(in.good());int elo=atoi(argv[3]),ehi=atoi(argv[4]);ofstream out(argv[5]);map<tuple<int,int,int>,set<vector<int>>> groups;U raw=0;string line;while(getline(in,line)){istringstream ss(line);string tag;ss>>tag;if(tag!="IMAGEEX")continue;int ei,hi,pi,h,d,k;ss>>ei>>hi>>pi>>h>>d>>k;assert(ss&&Es[hi][2]==h&&hi!=40&&pi!=790&&d&&find(Ps[pi].begin(),Ps[pi].end(),d)!=Ps[pi].end());if(ei<elo||ei>=ehi)continue;vector<int>P;for(int p:Ps[pi])P.push_back(M[p][I[d]]);P=sorted(P);for(int c=1;c<4;c++){groups[{ei,h,c}].insert(P);raw++;}}
 U count=0,covered=0,checked=0,open=0,pfirst=0,firsts=0,seconds=0,leaves=0,non=0;for(auto&[key,ps]:groups){auto[ei,h,c]=key;Search S(Es[ei][2],h,c,out);for(auto&P:ps)S.dispatch(P);count+=S.cases+S.covered;covered+=S.covered;checked+=S.checked;open+=S.open;pfirst+=S.prefixfirst;firsts+=S.firsts;seconds+=S.seconds;leaves+=S.leaves;non+=S.nonscalar;cout<<"GROUP "<<ei<<" "<<h<<" "<<c<<" "<<S.cases+S.covered<<" "<<S.covered<<" "<<S.checked<<" "<<S.open<<" "<<S.prefixfirst<<" "<<S.firsts<<" "<<S.seconds<<" "<<S.leaves<<" "<<S.nonscalar<<endl;}
 cout<<"CASESDONE "<<elo<<" "<<ehi<<" "<<raw<<" "<<groups.size()<<" "<<count<<" "<<covered<<" "<<checked<<" "<<open<<" "<<pfirst<<" "<<firsts<<" "<<seconds<<" "<<leaves<<" "<<non<<endl;return 0;}
int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):8,pl=argc>3?atoi(argv[3]):0,ph=argc>4?atoi(argv[4]):790;ofstream out(argc>5?argv[5]:"commonimage.wit");int H=argc>6?atoi(argv[6]):188,C=argc>7?atoi(argv[7]):2;bool all=argc>8?atoi(argv[8]):true;U count=0,f=0,s=0,l=0,n=0;for(int i=lo;i<hi;i++){Search S(tops[i],H,C,out);set<vector<int>> seen;for(int k=pl;k<ph;k++){if(k==790)continue;auto P=Ps[k];for(int p:P)if(p&&(all||p==1)){vector<int>Q;for(int q:P)Q.push_back(M[q][I[p]]);Q=sorted(Q);if(seen.insert(Q).second)S.dispatch(Q);}if((k-pl)%25==0||k+1==ph)cerr<<"PROG "<<i<<" "<<k<<" "<<S.cases<<" "<<S.firsts<<" "<<S.seconds<<" "<<S.leaves<<" "<<S.nonscalar<<" COVERED "<<S.covered<<" PREFIX "<<S.checked<<" OPEN "<<S.open<<" PFIRST "<<S.prefixfirst<<endl;}cout<<"TOP "<<i<<" "<<tops[i]<<" "<<H<<" "<<C<<" "<<S.cases<<" "<<S.firsts<<" "<<S.seconds<<" "<<S.leaves<<" "<<S.nonscalar<<" COVERED "<<S.covered<<" PREFIX "<<S.checked<<" OPEN "<<S.open<<" PFIRST "<<S.prefixfirst<<endl;count+=S.cases;f+=S.firsts;s+=S.seconds;l+=S.leaves;n+=S.nonscalar;}cout<<"DONE "<<lo<<" "<<hi<<" "<<pl<<" "<<ph<<" "<<H<<" "<<C<<" "<<all<<" "<<count<<" "<<f<<" "<<s<<" "<<l<<" "<<n<<endl;}
