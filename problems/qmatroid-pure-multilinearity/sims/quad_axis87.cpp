#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <set>
#include <map>
#include <cmath>
#include <fstream>
#include <cstdlib>
using namespace std;
using U=uint64_t;
int M[256][256],I[256],N[256],Fr[256],Hrep[256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
int pw(int a,int e){int r=1;while(e){if(e&1)r=M[r][a];a=M[a][a];e>>=1;}return r;}
int sm(int r,int v){return M[r][v&255] | (M[r][v>>8]<<8);}
int comp(int x,int y){int a=x&255,c=x>>8,b=y&255,d=y>>8;return (M[a][b]^M[c][Fr[d]]) | ((M[a][d]^M[c][Fr[b]])<<8);}
int inv(int x){int a=x&255,c=x>>8,D=N[a]^N[c];assert(D);int y=M[Fr[a]][I[D]] | (M[c][I[D]]<<8);assert(comp(x,y)==1 && comp(y,x)==1);return y;}
int topcan(int x){return (x&255)|(Hrep[x>>8]<<8);}
vector<int> span(const vector<int>& B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}return S;}
vector<int> sorted(vector<int>x){sort(x.begin(),x.end());return x;}
vector<vector<int>> spaces(int n,int d){set<vector<int>>S{{0}};for(int k=0;k<d;k++){set<vector<int>>T;for(const auto&s:S)for(int b=1;b<(1<<n);b++)if(!binary_search(s.begin(),s.end(),b)){vector<int>v=s;for(int x:s)v.push_back(x^b);sort(v.begin(),v.end());T.insert(v);}S=move(T);}return {S.begin(),S.end()};}
vector<vector<int>> reps(int d){set<vector<int>>seen;vector<vector<int>>R;for(auto V:spaces(7,d-1)){vector<int>P;for(int v:V){P.push_back(2*v);P.push_back(2*v+1);}if(seen.count(P))continue;R.push_back(P);for(int z:P)if(z){vector<int>S;for(int v:P)S.push_back(M[I[z]][v]);seen.insert(sorted(S));}}return R;}
vector<int> top_reps(){set<int>seen;vector<int>R;for(int c=0;c<256;c++)if(Hrep[c]==c)for(int a=0;a<256;a++)if(N[a]!=N[c]&&N[a^1]!=N[c]){int x=a|(c<<8);if(seen.count(x))continue;R.push_back(x);vector<int>orb{x};seen.insert(x);for(size_t i=0;i<orb.size();i++){int y=orb[i];for(int z:{y^1,inv(y),M[y&255][y&255]|(M[y>>8][y>>8]<<8)}){z=topcan(z);if(seen.insert(z).second)orb.push_back(z);}}}return R;}
constexpr int WN=256, QN=16384;
struct Edge{int a,s,k;};
// Quotient by W=<I,A>, with linear section using two pivot bits.
struct Quot {int a,piv,rest[14],encode[65536],decode[QN];Quot(int a):a(a){piv=31-__builtin_clz(a^ (a&1));assert(piv>0);int p=0;for(int i=1;i<16;i++)if(i!=piv)rest[p++]=i;for(int x=0;x<65536;x++){int y=x;if((y>>piv)&1)y^=a;y^=y&1;int q=0;for(int i=0;i<14;i++)q|=((y>>rest[i])&1)<<i;encode[x]=q;}for(int q=0;q<QN;q++){int y=0;for(int i=0;i<14;i++)y|=((q>>i)&1)<<rest[i];decode[q]=y;assert(encode[y]==q);} }};
struct Row{vector<U> bits; int count=0;};
struct Stats{uint64_t p=0,first=0,second=0,third=0,scalar=0,nonscalar=0,word2=0,word3=0;};
U bx(U x,int s){if(s&1)x=((x&0x5555555555555555ULL)<<1)|((x&0xAAAAAAAAAAAAAAAAULL)>>1);if(s&2)x=((x&0x3333333333333333ULL)<<2)|((x&0xCCCCCCCCCCCCCCCCULL)>>2);if(s&4)x=((x&0x0F0F0F0F0F0F0F0FULL)<<4)|((x&0xF0F0F0F0F0F0F0F0ULL)>>4);if(s&8)x=((x&0x00FF00FF00FF00FFULL)<<8)|((x&0xFF00FF00FF00FF00ULL)>>8);if(s&16)x=((x&0x0000FFFF0000FFFFULL)<<16)|((x&0xFFFF0000FFFF0000ULL)>>16);if(s&32)x=(x<<32)|(x>>32);return x;}
struct Search{
 int A; Quot Q; vector<Row> rows; Stats st; bool scalarTop; vector<int> H; ostream* witness; bool stopfirst;
 Search(int A,ostream* wit,bool stopfirst):A(A),Q(A),rows(256),scalarTop(A<256),witness(wit),stopfirst(stopfirst){for(int h=1;h<256;h++)if(N[h]==1)H.push_back(h);assert(H.size()==17);
 for(int r=2;r<256;r++){auto &row=rows[r];row.bits.resize(64*WN);int v[4]={0,1,r,r^1},w[4]={0,A,sm(r,A),A^sm(r,A)};for(int q=0;q<QN;q++){int L=Q.decode[q];bool ok=true;for(int W:w){int T=L^W;int n=N[T>>8];for(int V:v)if(N[(T&255)^V]==n){ok=false;break;}if(!ok)break;}if(ok){row.bits[q>>6]|=U(1)<<(q&63);row.count++;}}for(int s=1;s<64;s++)for(int j=0;j<WN;j++)row.bits[s*WN+j]=bx(row.bits[j],s);}}
 bool canonicalG(int F){int g=F>>8;return g==0 || g==Hrep[g];}
 vector<int> choose_basis(const vector<int>&P){vector<int>B; double best=1e100;for(int x:P)if(x>1 && rows[x].count){for(int y:P)if(y && y!=1&&y!=x&&y!=(x^1)){vector<int>b{1,x,y};auto V=span(b);double score=0;bool ok=true;for(int s=1;s<4;s++)for(int t=0;t<4;t++)if(t<(t^s)){int r=M[V[t^4]][I[V[s]]];if(!rows[r].count)ok=false;else score+=log((double)rows[r].count/QN);}if(!ok)continue;score+=log((double)rows[x].count/QN);if(score<best){best=score;B=b;}}}if(B.empty())return B;auto V=span(B);for(int x:P)if(find(V.begin(),V.end(),x)==V.end()){B.push_back(x);break;}return B;}
 bool solve(const vector<int>&P){ // true iff stopfirst requested and witness found
 for(int p:P)for(int q:P)if(p&&q&&p!=q&&!rows[M[p][I[q]]].count)return false;
 auto B=choose_basis(P);if(B.empty())return false;assert(B.size()==4);auto V=span(B);assert(sorted(V)==P);st.p++;
 vector<Edge> es[4];for(int d=1;d<4;d++)for(int s=1;s<(1<<d);s++)for(int a=0;a<(1<<d);a++)if(a<(a^s))es[d].push_back({a,s,M[V[a^(1<<d)]][I[V[s]]]});for(int d=1;d<4;d++)sort(es[d].begin(),es[d].end(),[&](Edge x,Edge y){return rows[x.k].count<rows[y.k].count;});assert(es[1].size()==1&&es[2].size()==6&&es[3].size()==28);
 int F[16]={};int S1=Q.encode[sm(V[2],1)],S2=Q.encode[sm(V[2],A)];
 // Last extension is a simultaneous intersection of translated bitsets.
 auto dfs=[&](auto&&self,int d,bool seenG)->bool{int off[28],hi[28];const U*mask[28];int m=0;for(auto e:es[d]){int z=Q.encode[F[e.a]^sm(e.k,F[e.s])];off[m]=z;hi[m]=z>>6;mask[m]=rows[e.k].bits.data()+WN*(z&63);m++;}for(int w=0;w<WN;w++){U u=mask[0][w^hi[0]];for(int j=1;j<m&&u;j++)u&=mask[j][w^hi[j]];if(d==2)st.word2++;if(d==3)st.word3++;while(u){int x=(w<<6)|__builtin_ctzll(u);u&=u-1;int f=Q.decode[x];if(d==1 && min({x,x^S1,x^S2,x^S1^S2})!=x)continue;if(scalarTop&&!seenG&&!canonicalG(f))continue;bool ng=seenG||(f>>8);if(d==1)st.first++;if(d==2)st.second++;if(d==3){st.third++;if(scalarTop&&!ng){st.scalar++;continue;}st.nonscalar++;if(witness){*witness<<"WIT "<<A<<" P";for(int b:B)*witness<<" "<<b;*witness<<" F "<<F[2]<<" "<<F[4]<<" "<<f<<"\n";}if(stopfirst)return true;continue;}for(int j=0;j<(1<<d);j++)F[j^(1<<d)]=F[j]^f;if(self(self,d+1,ng))return true;}}return false;};return dfs(dfs,1,false);
 }
};
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=1;a<256;a++)assert(I[a]);for(int a=0;a<256;a++){Fr[a]=pw(a,16);N[a]=M[a][Fr[a]];}for(int a=0;a<256;a++){int h=a;for(int b=0;b<256;b++)if(N[b]==N[a])h=min(h,b);Hrep[a]=h;}auto Ps=reps(4);assert(Ps.size()==791);auto ts=top_reps();cerr<<"TOP REPS "<<ts.size()<<"\n";for(size_t i=0;i<ts.size();i++)cerr<<i<<":"<<ts[i]<<" ";cerr<<"\n";
 int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):ts.size(),plo=argc>3?atoi(argv[3]):0,phi=argc>4?atoi(argv[4]):Ps.size();bool stop=argc>6&&atoi(argv[6]);ofstream out(argc>5?argv[5]:"witnesses.txt");for(int i=lo;i<hi;i++){Search s(ts[i],&out,stop);for(int j=plo;j<phi;j++){auto old=s.st;if(s.solve(Ps[j])){cout<<"EARLY "<<i<<" "<<j<<"\n";break;}if(j%25==0||j+1==phi||s.st.nonscalar!=old.nonscalar){auto &t=s.st;cout<<"PROG "<<i<<" "<<ts[i]<<" P "<<j<<" "<<t.p<<" FIRST "<<t.first<<" SECOND "<<t.second<<" THIRD "<<t.third<<" SCALAR "<<t.scalar<<" NON "<<t.nonscalar<<"\n";out.flush();}}auto&t=s.st;cout<<"DONE "<<i<<" "<<ts[i]<<" "<<plo<<" "<<phi<<" "<<t.p<<" "<<t.first<<" "<<t.second<<" "<<t.third<<" "<<t.scalar<<" "<<t.nonscalar<<"\n";}}
