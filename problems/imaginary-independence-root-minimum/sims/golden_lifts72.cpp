#define main symmetry_main
#include "golden_weighted_sym72.cpp"
#undef main
#include <numeric>
struct Profile { U code;unsigned H;int f,edge;array<R,8> W;};
// Positive coefficient for each set of available moved orbits.
Profile profile(U code,unsigned H,int f){int n=f+3;G g=decode(code,n);vector<int> F,M;for(int i=0;i<n;i++)((H>>i&1)?M:F).push_back(i);assert(M.size()==3);Profile a{code,H,f,0,{}};int e=0;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++,e++)if(g[M[i]]>>M[j]&1)a.edge|=1<<e;for(unsigned S=0;S<(1u<<f);S++){unsigned X=0;for(int i=0;i<f;i++)if(S>>i&1)X|=1u<<F[i];bool ind=true;for(int i:F)if((X>>i&1)&&(g[i]&X))ind=false;if(!ind)continue;unsigned m=0;for(int i=0;i<3;i++)if(!(g[M[i]]&X))m|=1u<<i;a.W[m]=add(a.W[m],xp(__builtin_popcount(S)));}return a;}
int rot(int x,int a){return ((x<<a)|(x>>(7-a)))&127;}
int canonical(int x){int b=x;for(int i=1;i<7;i++)b=min(b,rot(x,i));return b;}
struct Mask {array<int,128> avoid;R pairval;};
array<Mask,128> masks;array<R,15> XP;array<R,8> B;
void init(){for(int i=0;i<15;i++)XP[i]=xp(i);for(int i=0;i<=7;i++)B[i]=binompoly(i);for(int m=0;m<128;m++){auto &a=masks[m];a.avoid[0]=127;for(int S=1;S<128;S++)a.avoid[S]=a.avoid[S&(S-1)]&~rot(m,__builtin_ctz(S));for(int S=0;S<128;S++)a.pairval=add(a.pairval,mul(XP[__builtin_popcount(S)],B[__builtin_popcount(a.avoid[S])]));}}
array<R,8> values(int a,int b,int c){array<R,8> V{};V[0]={1,0,0,0};V[1]=V[2]=V[4]=B[7];V[3]=masks[a].pairval;V[5]=masks[b].pairval;V[6]=masks[c].pairval;R total{};for(int X=0;X<128;X++){if(canonical(X)!=X)continue;int mult=(X==0||X==127)?1:7;int Yavail=masks[a].avoid[X],Zavail=masks[b].avoid[X];for(int Y=Yavail;;Y=(Y-1)&Yavail){int z=__builtin_popcount(Zavail&masks[c].avoid[Y]);R term=mul(XP[__builtin_popcount(X)+__builtin_popcount(Y)],B[z]);for(auto& x:term)x*=mult;total=add(total,term);if(Y==0)break;}}V[7]=total;return V;}
int main(){init();vector<Profile> cases;int p,c,f,k;U code;unsigned H;while(cin>>p>>c>>f>>k>>code>>H){assert(p==7&&c==3&&k==3);cases.push_back(profile(code,H,f));}array<vector<Profile>,8> groups;for(auto a:cases)groups[a.edge].push_back(a);U total=0,hits=0;for(int e=0;e<8;e++){if(groups[e].empty())continue;vector<int> m[3];for(int i=0;i<3;i++)for(int a=0;a<128;a++){if(bool(a)!=bool(e>>i&1))continue;if(i<2&&canonical(a)!=a)continue; m[i].push_back(a);} // independent translations of orbits 1 and 2 normalize a,b; c may remain arbitrary
U lifts=0,localhits=0;for(int a:m[0])for(int b:m[1])for(int c:m[2]){auto V=values(a,b,c);lifts++;for(auto &prof:groups[e]){R r{};for(int i=0;i<8;i++)r=add(r,mul(prof.W[i],V[i]));if(zero(r)){localhits++;cout<<"EXACT_LIFT "<<prof.f<<" "<<prof.code<<" "<<prof.H<<" "<<a<<" "<<b<<" "<<c<<endl;}}}total+=lifts*groups[e].size();hits+=localhits;cout<<"LIFT edges="<<e<<" profiles="<<groups[e].size()<<" lifts="<<lifts<<" tests="<<lifts*groups[e].size()<<" hits="<<localhits<<endl;}cout<<"TOTAL "<<total<<" hits="<<hits<<endl;return 0;}
