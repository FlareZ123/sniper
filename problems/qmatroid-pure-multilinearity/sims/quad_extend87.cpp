#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <fstream>
#include <set>
#include <sstream>
#include <string>
using namespace std;
using U=uint64_t;
int M[256][256],I[256],Fr[256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
int pw(int a,int e){int r=1;while(e){if(e&1)r=M[r][a];a=M[a][a];e>>=1;}return r;}
int ev(int F,int u){return M[F&255][u]^M[F>>8][Fr[u]];}
vector<int> span(const vector<int>&B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}return S;}
struct Mask{U a=0,b=0;bool test(int x)const{return x<64?((a>>x)&1):((b>>(x-64))&1);}void set(int x){if(x<64)a|=U(1)<<x;else b|=U(1)<<(x-64);}int count()const{return __builtin_popcountll(a)+__builtin_popcountll(b);}Mask operator&(Mask o)const{return {a&o.a,b&o.b};}};
U bx(U x,int s){if(s&1)x=((x&0x5555555555555555ULL)<<1)|((x&0xAAAAAAAAAAAAAAAAULL)>>1);if(s&2)x=((x&0x3333333333333333ULL)<<2)|((x&0xCCCCCCCCCCCCCCCCULL)>>2);if(s&4)x=((x&0x0F0F0F0F0F0F0F0FULL)<<4)|((x&0xF0F0F0F0F0F0F0F0ULL)>>4);if(s&8)x=((x&0x00FF00FF00FF00FFULL)<<8)|((x&0xFF00FF00FF00FF00ULL)>>8);if(s&16)x=((x&0x0000FFFF0000FFFFULL)<<16)|((x&0xFFFF0000FFFF0000ULL)>>16);if(s&32)x=(x<<32)|(x>>32);return x;}
Mask shift(Mask m,int s){if(s&64)swap(m.a,m.b);return {bx(m.a,s&63),bx(m.b,s&63)};}
struct Edge{int a,s,k;array<Mask,128>sh;int count;};
struct Stats{uint64_t axes=0,top=0,prefix1=0,prefix2=0,local=0,complete=0,wordtests=0;};
struct Axis{int A;vector<int>P,F;int values[16][256];vector<Edge>es[4];Stats &stats;bool stop;
 Axis(int A,vector<int>B,vector<int>L,Stats&stats,bool stop):A(A),P(span(B)),F(span(L)),stats(stats),stop(stop){assert(P.size()==16&&set<int>(P.begin(),P.end()).size()==16&&P[1]==1&&F.size()==16&&F[1]==0);for(int i=0;i<16;i++)for(int u=0;u<256;u++)values[i][u]=ev(F[i],u);for(int d=1;d<4;d++)for(int s=1;s<(1<<d);s++)for(int a=0;a<(1<<d);a++)if(a<(a^s)){int k=M[P[a^(1<<d)]][I[P[s]]];es[d].push_back({a,s,k,{},0});}}
 bool verify_local(){for(int p=1;p<16;p++)for(int q=p+1;q<16;q++){int r=M[P[p]][I[P[q]]];for(int u=1;u<256;u++){int y=values[p][u]^M[r][values[q][u]],a=ev(A,u);for(int x:{0,u,a,u^a})for(int z:{0,u,a,u^a})if(y==(x^M[r][z]))return false;}}return true;}
 bool check(int B,const int beta[16],const vector<int>&us){for(int u:us){int a=ev(A,u)^B;auto E=span({1,u,a});sort(E.begin(),E.end());E.erase(unique(E.begin(),E.end()),E.end());assert(E.size()==4||E.size()==8);int cap=E.size()==4?1:3;uint8_t cnt[256]={};stats.wordtests++;for(int i=1;i<16;i++){int v=values[i][u]^beta[i];int ip=I[P[i]];for(int e:E){int z=M[ip][v^e];if(++cnt[z]>cap)return false;}}}return true;}
 bool solveB(int B,ostream&out){vector<int> special;for(int x=1;x<8;x++){int ufound=-1;for(int u=0;u<256;u++){int v=((x&1)?u:0)^((x&2)?1:0)^((x&4)?ev(A,u)^B:0);if(v==0){assert(ufound==-1);ufound=u;}}if(ufound>=0)special.push_back(ufound);}if(set<int>(special.begin(),special.end()).size()!=6)return false;assert(special.size()==6);stats.top++;
 // Every special top kernel gives exactly a two-dimensional top output plane containing 1.
 vector<vector<int>> E;for(int u:special){auto e=span({1,u,ev(A,u)^B});sort(e.begin(),e.end());e.erase(unique(e.begin(),e.end()),e.end());assert(e.size()==4);E.push_back(e);}
 for(int d=1;d<4;d++)for(auto &e:es[d]){Mask bad;int i=e.a^(1<<d),s=e.s,r=e.k;for(int t=0;t<6;t++){int u=special[t],f=values[i][u]^M[r][values[s][u]];for(int x:E[t])for(int y:E[t])bad.set((f^x^M[r][y])>>1);}Mask good{~bad.a,~bad.b};e.count=good.count();if(!e.count)return false;for(int x=0;x<128;x++)e.sh[x]=shift(good,x);}for(int d=1;d<4;d++)sort(es[d].begin(),es[d].end(),[](const Edge&a,const Edge&b){return a.count<b.count;});
 vector<int> other;for(int u=0;u<256;u++)if(find(special.begin(),special.end(),u)==special.end())other.push_back(u);
 // Order ordinary u by top output span (only a heuristic, all retained).
 int beta[16]={};auto dfs=[&](auto&&self,int d)->bool{Mask good{~U(0),~U(0)};for(auto &e:es[d]){int k=(beta[e.a]^M[e.k][beta[e.s]])>>1;good=good&e.sh[k];if(!good.a&&!good.b)return false;}for(int h=0;h<2;h++){U m=h?good.b:good.a;while(m){int x=64*h+__builtin_ctzll(m);m&=m-1;int b=2*x;if(d==1 && ((b^P[2])>>1)<x)continue;if(d==1)stats.prefix1++;if(d==2)stats.prefix2++;for(int j=0;j<(1<<d);j++)beta[j^(1<<d)]=beta[j]^b;if(d<3){if(self(self,d+1))return true;continue;}stats.local++;if(!check(B,beta,other))continue; // optional independent special replay
 assert(check(B,beta,special));stats.complete++;out<<"EXT "<<A<<" P "<<P[1]<<" "<<P[2]<<" "<<P[4]<<" "<<P[8]<<" F "<<F[2]<<" "<<F[4]<<" "<<F[8]<<" B "<<B<<" beta "<<beta[2]<<" "<<beta[4]<<" "<<beta[8]<<"\n";out.flush();if(stop)return true;}}return false;};return dfs(dfs,1);}
 void solve(ostream&out){stats.axes++;assert(verify_local());int a1=ev(A,1);assert(a1!=0&&a1!=1);for(int B=0;B<256;B++){if(B==0||B==1||B==a1||B==(a1^1))continue;if(B!=min({B,B^1,B^a1,B^a1^1}))continue;if(solveB(B,out)&&stop)return;}}
};
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=0;a<256;a++)Fr[a]=pw(a,16);if(argc<2){cerr<<"usage witnessfile [lo hi]";return 1;}ifstream in(argv[1]);int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):2147483647;bool stop=argc>4&&atoi(argv[4]);Stats st;string line;int n=0;while(getline(in,line)){if(n>=hi)break;int j=n++;if(j<lo)continue;istringstream s(line);string a,b,c;int A,p0,p1,p2,p3,f1,f2,f3;s>>a>>A>>b>>p0>>p1>>p2>>p3>>c>>f1>>f2>>f3;assert(s&&a=="WIT"&&b=="P"&&c=="F"&&p0==1);Axis ax(A,{p0,p1,p2,p3},{0,f1,f2,f3},st,stop);ax.solve(cout);if(j%100==0||j+1==hi)cerr<<"PROG "<<j<<" "<<st.axes<<" "<<st.top<<" "<<st.prefix1<<" "<<st.prefix2<<" "<<st.local<<" "<<st.complete<<" "<<st.wordtests<<"\n";}cerr<<"DONE "<<lo<<" "<<n<<" "<<st.axes<<" "<<st.top<<" "<<st.prefix1<<" "<<st.prefix2<<" "<<st.local<<" "<<st.complete<<" "<<st.wordtests<<"\n";}
