#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <set>
#include <map>
using namespace std;using U=uint64_t;
int M[256][256],I[256],N[256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
int pw(int a,int e){int r=1;while(e){if(e&1)r=M[r][a];a=M[a][a];e>>=1;}return r;}
vector<int> span(const vector<int>&B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}return S;}
vector<int> sorted(vector<int>x){sort(x.begin(),x.end());return x;}
vector<vector<int>> spaces(int n,int d){set<vector<int>>S{{0}};for(int k=0;k<d;k++){set<vector<int>>T;for(auto&s:S)for(int b=1;b<(1<<n);b++)if(!binary_search(s.begin(),s.end(),b)){vector<int>v=s;for(int x:s)v.push_back(x^b);T.insert(sorted(v));}S=move(T);}return {S.begin(),S.end()};}
vector<vector<int>> reps(int d){set<vector<int>>seen;vector<vector<int>>R;for(auto Q:spaces(7,d-1)){vector<int>P;for(int v:Q){P.push_back(2*v);P.push_back(2*v+1);}if(seen.count(P))continue;R.push_back(P);for(int z:P)if(z){vector<int>S;for(int v:P)S.push_back(M[I[z]][v]);seen.insert(sorted(S));}}return R;}
vector<int> basis(vector<int>P){vector<int>B;set<int>S{0};for(int p:P)if(!S.count(p)){B.push_back(p);auto N=S;for(int x:S)N.insert(x^p);S=move(N);}return B;}
struct Edge{int a,s,k;};
vector<int> tops(){set<int>seen;vector<int>out;for(int a=2;a<256;a++)if(!seen.count(a)){vector<int>Q{a};seen.insert(a);for(int i=0;i<(int)Q.size();i++){int x=Q[i];for(int y:{x^1,I[x],M[x][x]}){assert(y>1);if(seen.insert(y).second)Q.push_back(y);}}out.push_back(a);}assert(out.size()==8);return out;}
struct Search{
 int a,E[4],q[256],rep[64];U masks[256][64];vector<U> normMasks;uint64_t pref=0,leaves=0,large=0,norm=0;int mx=0;array<uint64_t,257>hist{};
 Search(int a):a(a){E[0]=0;E[1]=1;E[2]=a;E[3]=a^1;fill(q,q+256,-1);int n=0;for(int x=0;x<256;x++)if(q[x]==-1){rep[n]=x;for(int e:E)q[x^e]=n;n++;}assert(n==64);for(int j=0;j<6;j++)for(int x=0;x<64;x++)assert(q[rep[x]^rep[1<<j]]==(x^(1<<j)));for(int r=2;r<256;r++)for(int j=0;j<64;j++){U mask=0;for(int e:E)mask|=U(1)<<q[rep[j]^M[r][e]];masks[r][j]=mask;}set<int>ns;set<U>mm;for(int c=1;c<256;c++)if(ns.insert(N[c]).second)for(int z:rep){U m=0;for(int h=1;h<256;h++)if(N[h]==1)m|=U(1)<<q[z^M[c][h]];mm.insert(m);}normMasks={mm.begin(),mm.end()};sort(normMasks.begin(),normMasks.end(),[](U x,U y){return __builtin_popcountll(x)<__builtin_popcountll(y);});}
 void solve(const vector<int>&H,int hi){auto B=basis(H);auto V=span(B);assert(V[1]==1&&V.size()==8);vector<Edge>es[3];for(int d=1;d<3;d++)for(int s=1;s<(1<<d);s++)for(int h=0;h<(1<<d);h++)if(h<(h^s))es[d].push_back({h,s,M[V[h^(1<<d)]][I[V[s]]]});vector<pair<int,vector<Edge>>> ext;for(int r=1;r<256;r++){int mn=256;for(int v:H)mn=min(mn,r^v);if(mn!=r)continue;bool gf16=true;for(int p:H)if(pw(p,16)!=p)gf16=false;if(gf16&&pw(r,16)==r)continue;vector<Edge>e;for(int s=1;s<8;s++)for(int h=0;h<8;h++)if(h<(h^s))e.push_back({h,s,M[r^V[h]][I[V[s]]]});assert(e.size()==28);ext.push_back({r,e});}int F[8]={};for(int f:rep){bool canon=true;for(int e:E)if(q[f^M[V[2]][e]]<q[f])canon=false;if(!canon)continue;bool ok=true;for(auto e:es[1])if((masks[e.k][0]>>q[f])&1)ok=false;if(!ok)continue;F[2]=F[3]=f;for(int g:rep){ok=true;for(auto e:es[2])if((masks[e.k][0]>>q[g^F[e.a]^M[e.k][F[e.s]]])&1){ok=false;break;}if(!ok)continue;F[4]=F[5]=g;F[6]=F[7]=f^g;pref++;for(auto& [r,ed]:ext){U S=~U(0);for(auto e:ed){S&=~masks[e.k][q[F[e.a]^M[e.k][F[e.s]]]];if(!S)break;}if(!S)continue;leaves++;int sz=4*__builtin_popcountll(S);hist[sz]++;if(sz>mx){mx=sz;cout<<"MAX "<<a<<" "<<sz<<" H "<<hi<<" R "<<r<<" F "<<f<<" "<<g<<" MASK "<<S<<endl;}if(sz>=66){large++;cout<<"LARGE "<<a<<" "<<sz<<" "<<hi<<" "<<r<<" "<<f<<" "<<g<<" "<<S<<"\n";} // Direct norm containment for every scalar top class.
 if(sz>=17){int pop=sz/4;for(U m:normMasks){if(__builtin_popcountll(m)>pop)break;if(!(m&~S)){norm++;if(norm<=10)cout<<"NORM "<<a<<" "<<sz<<" H "<<hi<<" R "<<r<<" F "<<f<<" "<<g<<" MASK "<<S<<endl;break;}}}
 }}}
 }
};
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=1;a<256;a++)assert(I[a]);for(int a=0;a<256;a++)N[a]=pw(a,17);auto A=tops();auto H=reps(3);assert(H.size()==381);int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):8;for(int i=lo;i<hi;i++){Search s(A[i]);for(int j=0;j<381;j++)s.solve(H[j],j);cout<<"DONE "<<i<<" "<<A[i]<<" PREFIX "<<s.pref<<" LEAF "<<s.leaves<<" MAX "<<s.mx<<" LARGE "<<s.large<<" NORM "<<s.norm<<" HIST";for(int j=0;j<257;j++)if(s.hist[j])cout<<" "<<j<<":"<<s.hist[j];cout<<endl;}}
