#define main direct_main
#include "binary-nine-trace-scion-direct-agent32.cpp"
#undef main
struct Basis{array<U,N>b{};int d=0;bool add(int x){while(x){int i=31-__builtin_clz(x);if(!b[i]){b[i]=x;d++;return true;}x^=b[i];}return false;}bool has(int x)const{while(x){int i=31-__builtin_clz(x);if(!b[i])return false;x^=b[i];}return true;}vector<U>elements()const{vector<U>v{0};for(int x:b)if(x){int n=v.size();for(int i=0;i<n;i++)v.push_back(x^v[i]);}return v;}};
U invEv[Q][Q];uint64_t tests=0,eligible=0,closureNodes=0,invariant=0,starPairs=0;
int maxdim=0;
bool extend(int z,int x,int y,int t,const Basis&B,const array<U,Q>&g){invariant++;auto u=B.elements();vector<U> S;for(int a=0;a<Q;a++)if(B.has(invEv[a][x]^t))S.push_back(a);assert(S.size()==32);assert(find(S.begin(),S.end(),0)==S.end());int a0=S[0];Basis W;for(int w=1;w<Q;w++){bool ok=1;for(int a:S)if(!B.has(invEv[a][w]^invEv[a0][w])){ok=0;break;}if(ok)W.add(w);}assert(W.d>=2);if(W.d>maxdim){maxdim=W.d;cout<<"best "<<maxdim<<" z "<<z<<" wpair "<<x<<" "<<y<<" t "<<t<<endl;}if(W.d<4)return false;cout<<"FOUND z "<<z<<" wpair "<<x<<" "<<y<<" t "<<t<<" U";for(int a:B.b)if(a)cout<<" "<<a;cout<<" W";for(int a:W.b)if(a)cout<<" "<<a;cout<<" offset slope "<<a0<<endl;return true;}
bool solve(int z,int x,int y,int t,const array<U,Q>&g){tests++;array<uint8_t,Q>vis{};vis[0]=1;vector<Basis> bs;vector<U> reps;int total=0;const int gt=g[t];auto f=[&](int a){return g[a^t]^gt;};
 for(int a=1;a<Q;a++)if(!vis[a]){Basis B;int cur=a,n=0;do{vis[cur]=1;n++;if(B.d<=5)B.add(cur);cur=f(cur);}while(cur!=a);if(B.d<=5&&n<=31&&!B.has(t)){bs.push_back(B);reps.push_back(a);total+=n;}}
 if(total<31)return false;eligible++;
 auto close=[&](Basis& B){for(;;){if(B.d>5||B.has(t))return false;int d=B.d;auto v=B.elements();for(int a:v){B.add(f(a));if(B.d>5)return false;}if(B.d==d)return true;}};
 function<bool(Basis,int)> dfs=[&](Basis B,int start){closureNodes++;if(B.d==5)return extend(z,x,y,t,B,g);for(int i=start;i<(int)bs.size();i++){if(B.has(reps[i]))continue;Basis C=B;for(int a:bs[i].b)if(a)C.add(a);if(!close(C))continue;if(dfs(C,i+1))return true;}return false;};return dfs(Basis{},0);
}
int main(int argc,char**argv){setup();int z0=argc>1?atoi(argv[1]):0,z1=argc>2?atoi(argv[2]):Q;int lim=argc>3?atoi(argv[3]):128;trace8=argc>4?atoi(argv[4]):1;vector<int>offsets;for(int t=1;t<Q;t++)if(__builtin_popcount(t)<=4)offsets.push_back(t);assert(offsets.size()==255);
 for(int z=z0;z<z1;z++){for(int a=1;a<Q;a++){array<uint8_t,Q>vis{};for(int x=0;x<Q;x++){int y=star(x,a,z);assert(!vis[y]);vis[y]=1;invEv[a][y]=x;}}
 for(int x=1;x<lim;x++)for(int y=x+1;y<lim;y++)if((x^y)>y){spaces2++;array<U,Q>g{};array<uint8_t,Q>seen{},seen2{};for(int a=0;a<Q;a++){int u=invEv[a][x],v=invEv[a][y];assert(!seen[u]&&!seen2[u^v]);seen[u]=1;seen2[u^v]=1;g[u]=v;}for(int t:offsets)if(solve(z,x,y,t,g))return 0;}
 cout<<"through "<<z<<" pairs "<<spaces2<<" tests "<<tests<<" eligible "<<eligible<<" closure nodes "<<closureNodes<<" invariant "<<invariant<<" best "<<maxdim<<endl;
 }cout<<"NO SOLUTION z "<<z0<<" "<<z1<<" pairs "<<spaces2<<" tests "<<tests<<" eligible "<<eligible<<" closure nodes "<<closureNodes<<" invariant "<<invariant<<" best "<<maxdim<<endl;return 0;}
