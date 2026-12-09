#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using B=bitset<259>;
const int N=18, M=259;const U FULL=(1u<<N)-1, X=1u<<N,Y=1u<<(N+1);
U adj[N]={21986,76613,176778,52436,200488,258065,244619,244557,259283,195798,260889,194266,94181,90086,245545,217068,194034,118772};
int pop(U x){return __builtin_popcount(x);}int first(U x){return __builtin_ctz(x);}int E[M][M];U p[M];bool req[M],active[M];
struct Scope{U S,zero;array<U,4> bits,priv;int n,ed;array<B,5> w;};
vector<Scope> scopes;int pos[1<<N];
void init(){fill(pos,pos+(1<<N),-1);for(U S=0;S<=FULL;S++)if(pop(S)<=4){Scope a{};a.S=S;a.n=pop(S);int k=0;for(U T=S;T;T&=T-1){U b=T&-T;a.bits[k++]=b;a.ed+=pop(adj[first(b)]&S);}a.ed/=2;for(U T=FULL&~S;T;T&=T-1){int v=first(T);U z=adj[v]&S;if(!z)a.zero|=1u<<v;else if(pop(z)==1)for(int j=0;j<a.n;j++)if(a.bits[j]==z)a.priv[j]|=1u<<v;}for(int i=0;i<M;i++){U z=p[i]&S;if(!z)a.w[0].set(i);else if(pop(z)==1)for(int j=0;j<a.n;j++)if(a.bits[j]==z)a.w[j+1].set(i);}pos[S]=scopes.size();scopes.push_back(a);}}
U neighbors(int v,U a,U b,int e){if(v==N)return a|(e?Y:0);if(v==N+1)return b|(e?X:0);return adj[v]|((a>>v&1)?X:0)|((b>>v&1)?Y:0);}
U component(U W,U a,U b,int e){U c=W&-W,Q=c;while(Q){int v=first(Q);Q&=Q-1;U z=neighbors(v,a,b,e)&W&~c;c|=z;Q|=z;}return c;}
U targets(U C,U a,U b,int e){auto &s=scopes[pos[C&FULL]];U z=0;bool x=C&X,y=C&Y;U avoid=(x?a:0)|(y?b:0);for(int k=0;k<s.n;k++)if(s.priv[k]&~avoid)z|=s.bits[k];if(x&&(s.zero&a&~(y?b:0)))z|=X;if(y&&(s.zero&b&~(x?a:0)))z|=Y;
 // A core vertex that is outside C but still white in another component cannot neighbor C.
 if(!x&&pop(neighbors(N,a,b,e)&C)==1)z|=neighbors(N,a,b,e)&C;
 if(!y&&pop(neighbors(N+1,a,b,e)&C)==1)z|=neighbors(N+1,a,b,e)&C;
 return z;}
bool clear(U W,U a,U b,int e){while(W){U z=0;for(U T=W;T;){U C=component(T,a,b,e);T&=~C;z|=targets(C,a,b,e);}if(!z)return false;W&=~z;}return true;}
int main(){ifstream in("types.txt");int m,r;in>>m>>r;assert(m==M);for(int i=0;i<M;i++)in>>p[i]>>req[i]>>active[i];for(int i=0;i<M;i++){string s;in>>s;for(int j=0;j<M;j++)E[i][j]=s[j]-'0';}init();int round=0;while(true){round++;bool change=false;B alive;for(int i=0;i<M;i++)if(active[i])alive.set(i);B V[M][2];for(int i=0;i<M;i++)for(int j=0;j<M;j++)if(active[j])for(int e=0;e<2;e++)if(E[i][j]>>e&1)V[i][e].set(j);int nbad=0,forced=0;long checks=0;
 for(int i=0;i<M;i++)if(active[i])for(int j=i;j<M;j++)if(active[j]&&E[i][j]){int old=E[i][j],good=old;B needs[2];for(int e=0;e<2;e++)if(old>>e&1){B C[4];for(int x=0;x<2;x++)for(int y=0;y<2;y++)C[x+2*y]=V[i][x]&V[j][y];for(auto&s:scopes){U W=s.S|X|Y;U a=p[i],b=p[j];if(!e&&(!(a&s.S)||!(b&s.S)))continue;int ed=s.ed+pop(a&s.S)+pop(b&s.S)+e;if(ed<s.n+1)continue;U z=targets(W,a,b,e);if(!z||z==W)continue;if(component(W,a,b,e)!=W)continue;if(ed!=s.n+1&&!clear(W&~z,a,b,e))continue;checks++;U missing=W&~z;while(missing){U bit=missing&-missing;missing&=~bit;int t=0,pat=0;if(bit==X)pat=1;else if(bit==Y)pat=2;else{for(int k=0;k<s.n;k++)if(s.bits[k]==bit)t=k+1;}B can=s.w[t]&C[pat];size_t n=can.count();if(!n){good&=~(1<<e);break;}if(n==1){needs[e]|=can;}}
 if(!(good>>e&1))break;}}
 if(old!=good){E[i][j]=E[j][i]=good;change=true;nbad+=pop(old)-pop(good);if(!good&&req[i]&&req[j]&&i!=j){cerr<<"CONTRADICTION pair "<<p[i]<<" "<<p[j]<<" round "<<round<<"\n";return 0;}}
 if(req[i]&&req[j]&&i!=j&&good){B both=good==3?(needs[0]&needs[1]):needs[good==2];for(int k=0;k<M;k++)if(both[k]&&!req[k])req[k]=true,forced++,change=true;}
 }
 for(int i=0;i<M;i++)if(active[i])for(int j=0;j<M;j++)if(req[j]&&i!=j&&!E[i][j]){if(req[i]){cerr<<"CONTRADICTION elimination "<<p[i]<<" "<<p[j]<<"\n";return 0;}active[i]=false;change=true;break;}
 cerr<<"round "<<round<<" reduced "<<nbad<<" forced "<<forced<<" required "<<count(req,req+M,true)<<" active "<<count(active,active+M,true)<<" checks "<<checks<<"\n";
 if(!change)break;if(round>=10)break;}
 ofstream out("pairtypes.txt");out<<M<<" "<<count(req,req+M,true)<<"\n";for(int i=0;i<M;i++)out<<p[i]<<" "<<req[i]<<" "<<active[i]<<"\n";for(int i=0;i<M;i++){for(int j=0;j<M;j++)out<<E[i][j];out<<"\n";}
}
