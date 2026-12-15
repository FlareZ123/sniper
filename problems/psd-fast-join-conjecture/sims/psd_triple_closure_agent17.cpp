// A17: exact three-exterior-vertex consistency, no ambient order cap.
// Input is A5's independently replayable 18-core pairtypes.txt.
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t; constexpr int N=18,M=259; using B=bitset<M>;
constexpr U X=1u<<N,Y=1u<<(N+1),FULL=X-1;
U adj[N]={21986,76613,176778,52436,200488,258065,244619,244557,259283,195798,260889,194266,94181,90086,245545,217068,194034,118772};
U p[M]; int E[M][M]; bool req[M],active[M];
int pop(U x){return __builtin_popcount(x);}int first(U x){return __builtin_ctz(x);}
struct Scope{U S,zero;array<U,6> bits,priv;int n,ed;array<B,7>w;};
vector<Scope> scopes; int pos[1<<N];
void init(int cap){
 fill(pos,pos+(1<<N),-1);
 for(U S=0;S<=FULL;S++)if(pop(S)<=cap){
  Scope a{};a.S=S;a.n=pop(S);int k=0;
  for(U T=S;T;T&=T-1){U b=T&-T;a.bits[k++]=b;a.ed+=pop(adj[first(b)]&S);}a.ed/=2;
  for(U T=FULL&~S;T;T&=T-1){int v=first(T);U z=adj[v]&S;
   if(!z)a.zero|=1u<<v;else if(pop(z)==1)for(int j=0;j<a.n;j++)if(a.bits[j]==z)a.priv[j]|=1u<<v;}
  for(int i=0;i<M;i++){U z=p[i]&S;if(!z)a.w[0].set(i);else if(pop(z)==1)for(int j=0;j<a.n;j++)if(a.bits[j]==z)a.w[j+1].set(i);}
  pos[S]=scopes.size();scopes.push_back(a);
 }
}
U nb(int v,U a,U b,int e){if(v==N)return a|(e?Y:0);if(v==N+1)return b|(e?X:0);return adj[v]|((a>>v&1)?X:0)|((b>>v&1)?Y:0);}
U component(U W,U a,U b,int e){U c=W&-W,Q=c;while(Q){int v=first(Q);Q&=Q-1;U z=nb(v,a,b,e)&W&~c;c|=z;Q|=z;}return c;}
U targets(U C,U a,U b,int e){
 auto&s=scopes[pos[C&FULL]];U z=0;bool x=C&X,y=C&Y;U avoid=(x?a:0)|(y?b:0);
 for(int k=0;k<s.n;k++)if(s.priv[k]&~avoid)z|=s.bits[k];
 if(x&&(s.zero&a&~(y?b:0)))z|=X;if(y&&(s.zero&b&~(x?a:0)))z|=Y;
 if(!x&&pop(nb(N,a,b,e)&C)==1)z|=nb(N,a,b,e)&C;
 if(!y&&pop(nb(N+1,a,b,e)&C)==1)z|=nb(N+1,a,b,e)&C;
 return z;
}
bool clear(U W,U a,U b,int e){while(W){U z=0;for(U T=W;T;){U C=component(T,a,b,e);T&=~C;z|=targets(C,a,b,e);}if(!z)return false;W&=~z;}return true;}
// Generic small graph test, independent of the original pair certificate.
bool tree6(int c,int a,int b,int e,int pattern,int r){
 int A[6]={};int edges=0;auto join=[&](int i,int j){A[i]|=1<<j;A[j]|=1<<i;edges++;};
 if(c&1)join(0,1);if(c&2)join(0,2);if(c&4)join(1,2);
 for(int i=0;i<3;i++){if(a>>i&1)join(i,3);if(b>>i&1)join(i,4);if(r>>i&1)join(i,5);}
 if(e)join(3,4);if(pattern&1)join(3,5);if(pattern&2)join(4,5);
 if(edges!=5)return false;int s=1,Q=1;while(Q){int v=first(Q);Q&=Q-1;int z=A[v]&~s;s|=z;Q|=z;}return s==63;
}
unsigned char bad[8][8][8][2][4];
struct Trip{int c;array<unsigned char,M>row;array<B,256>group;};
vector<Trip> triples;
using C4=array<B,4>;
vector<C4> compat;
int id(int i,int j,int e){return (i*M+j)*2+e;}
void init3(){
 for(int c=0;c<8;c++)for(int a=0;a<8;a++)for(int b=0;b<8;b++)for(int e=0;e<2;e++)for(int pat=0;pat<4;pat++)
  for(int r=0;r<8;r++)if(tree6(c,a,b,e,pat,r))bad[c][a][b][e][pat]|=1<<r;
 for(int x=0;x<N;x++)for(int y=x+1;y<N;y++)for(int z=y+1;z<N;z++){
  Trip t{};t.c=(adj[x]>>y&1)|((adj[x]>>z&1)<<1)|((adj[y]>>z&1)<<2);
  for(int i=0;i<M;i++){int r=(p[i]>>x&1)|((p[i]>>y&1)<<1)|((p[i]>>z&1)<<2);t.row[i]=r;t.group[1<<r].set(i);}
  for(int m=1;m<256;m++)t.group[m]=t.group[m&-m]|t.group[m&(m-1)];
  triples.push_back(move(t));
 }
 compat.resize(M*M*2);
 long long allowed=0;
 B V[M][2];for(int i=0;i<M;i++)for(int j=0;j<M;j++)if(active[j])for(int e=0;e<2;e++)if(E[i][j]>>e&1)V[i][e].set(j);
 for(int i=0;i<M;i++)if(active[i])for(int j=i;j<M;j++)if(active[j])for(int e=0;e<2;e++)if(E[i][j]>>e&1){
  auto&C=compat[id(i,j,e)];for(int pat=0;pat<4;pat++)C[pat]=V[i][pat&1]&V[j][pat>>1];
  for(auto&t:triples){auto masks=bad[t.c][t.row[i]][t.row[j]][e];
   for(int pat=0;pat<4;pat++)if(masks[pat])C[pat]&=~t.group[masks[pat]];}
  for(auto&v:C)allowed+=v.count();
 }
 cerr<<"triple candidates "<<allowed<<" (unordered first pair, repetition permitted)\n";
}
// Full-core unconditional requirements; exact PSD in fixed core.
U comp0(U W){U c=W&-W,Q=c;while(Q){int v=first(Q);Q&=Q-1;U z=adj[v]&W&~c;c|=z;Q|=z;}return c;}
U tar0(U W){U z=0;for(U T=W;T;){U C=comp0(T);T&=~C;for(U A=FULL&~W;A;A&=A-1){U a=adj[first(A)]&C;if(pop(a)==1)z|=a;}}return z;}
vector<B> coreclauses;
void initcore(){
 set<string> seen;
 for(U W=1;W<=FULL;W++)if(comp0(W)==W){
  U z=tar0(W);if(!z||z==W)continue;U left=W&~z;while(left){U f=tar0(left);if(!f)break;left&=~f;}if(left)continue;
  for(U Q=W&~z;Q;Q&=Q-1){U bit=Q&-Q;B c;for(int i=0;i<M;i++)if((p[i]&W)==bit)c.set(i);if(seen.insert(c.to_string()).second)coreclauses.push_back(c);}
 }
 cerr<<"core unconditional clauses "<<coreclauses.size()<<"\n";
}
vector<B> one[M][2];
void initone(){
 // In the N+1 graph, the second extra vertex is absent (row 0 and no edge).
 long long total=0;
 for(int i=0;i<M;i++)if(active[i]){
  set<string> seen[2];
  for(auto&s:scopes)if(s.n<=5&&(p[i]&s.S)){
   U W=s.S|X,a=p[i];if(component(W,a,0,0)!=W)continue;
   U z=targets(W,a,0,0);if(!z||z==W||!clear(W&~z,a,0,0))continue;
   for(U Q=W&~z;Q;Q&=Q-1){U bit=Q&-Q;int e=bit==X,t=0;if(!e)for(int k=0;k<s.n;k++)if(s.bits[k]==bit)t=k+1;
    B c=s.w[t];if(seen[e].insert(c.to_string()).second)one[i][e].push_back(c);
   }
  }
  total+=one[i][0].size()+one[i][1].size();
 }
 cerr<<"one-white-exterior clauses "<<total<<"\n";
}
int main(int argc,char**argv){
 int cap=argc>1?atoi(argv[1]):5;assert(cap>=5&&cap<=6);
 ifstream in("pairtypes.txt");int m,r;in>>m>>r;assert(m==M);
 for(int i=0;i<M;i++)in>>p[i]>>req[i]>>active[i];
 for(int i=0;i<M;i++){string s;in>>s;assert(s.size()==M);for(int j=0;j<M;j++)E[i][j]=s[j]-'0';}
 init(cap);init3();initcore();initone();
 int round=0;
 while(true){
  round++;bool change=false;B alive,mandatory;for(int i=0;i<M;i++){if(active[i])alive.set(i);if(req[i])mandatory.set(i);}
  B V[M][2];for(int i=0;i<M;i++)for(int j=0;j<M;j++)if(active[j])for(int e=0;e<2;e++)if(E[i][j]>>e&1)V[i][e].set(j);
  long long reduced=0,forced=0,checks=0,tri_fail=0,clause_fail=0;
  for(int i=0;i<M;i++)if(active[i])for(int j=i;j<M;j++)if(active[j]&&E[i][j]){
   int old=E[i][j],good=old;B needs[2];
   for(int e=0;e<2;e++)if(old>>e&1){
    C4 C=compat[id(i,j,e)];B uni;
    for(int pat=0;pat<4;pat++){C[pat]&=V[i][pat&1]&V[j][pat>>1];uni|=C[pat];}
    B must=mandatory;must.reset(i);must.reset(j);
    if((must&~uni).any()){good&=~(1<<e);tri_fail++;continue;}
    auto add=[&](B can){if(!can.any())return false;if(can.count()==1)needs[e]|=can;return true;};
    bool ok=true;
    for(auto&c:coreclauses)if(!c[i]&&!c[j]&&!add(c&uni)){ok=false;break;}
    if(ok)for(int x=0;x<2&&ok;x++)for(auto&c:one[i][x])if(!(e==x&&c[j])&&!add(c&(C[x]|C[x+2]))){ok=false;break;}
    if(ok)for(int y=0;y<2&&ok;y++)for(auto&c:one[j][y])if(!(e==y&&c[i])&&!add(c&(C[2*y]|C[2*y+1]))){ok=false;break;}
    if(!ok){good&=~(1<<e);clause_fail++;continue;}
    // New: all scopes of up to cap core vertices, with both exteriors white,
    // or one exterior white and the other blue. Actual known blue rows may
    // cause forcing; all missing targets must have a triple-compatible witness.
    U a=p[i],b=p[j];
    for(auto&s:scopes){
     for(int mask=1;mask<4;mask++){
      U W=s.S|((mask&1)?X:0)|((mask&2)?Y:0);
      if(!s.S&&mask!=3)continue;
      if(mask==3&&s.n>cap-1)continue;
      if((mask&1)&&!(a&s.S)&&(!(mask&2)||!e))continue;
      if((mask&2)&&!(b&s.S)&&(!(mask&1)||!e))continue;
      int ed=s.ed+((mask&1)?pop(a&s.S):0)+((mask&2)?pop(b&s.S):0)+(mask==3?e:0);
      if(ed<pop(W)-1)continue;
      U z=targets(W,a,b,e);if(!z||z==W||component(W,a,b,e)!=W)continue;
      if(ed!=pop(W)-1&&!clear(W&~z,a,b,e))continue;
      checks++;
      for(U Q=W&~z;Q;Q&=Q-1){
       U bit=Q&-Q;int t=0;
       if(bit!=X&&bit!=Y)for(int k=0;k<s.n;k++)if(s.bits[k]==bit)t=k+1;
       B can;
       for(int pat=0;pat<4;pat++){
        if((mask&1)&&((pat&1)!=int(bit==X)))continue;
        if((mask&2)&&((pat>>1)!=int(bit==Y)))continue;
        can|=C[pat];
       }
       if(!add(can&s.w[t])){ok=false;break;}
      }
      if(!ok)break;
     }
     if(!ok)break;
    }
    if(!ok){good&=~(1<<e);clause_fail++;}
   }
   if(old!=good){E[i][j]=E[j][i]=good;change=true;reduced+=pop(old)-pop(good);}
   if(i!=j&&req[i]&&req[j]&&!good){cout<<"CONTRADICTION required pair "<<p[i]<<" "<<p[j]<<" round "<<round<<"\n";return 0;}
   if(i!=j&&req[i]&&req[j]&&good){B both=good==3?(needs[0]&needs[1]):needs[good==2];for(int k=0;k<M;k++)if(both[k]&&!req[k]){req[k]=true;forced++;change=true;}}
  }
  for(int i=0;i<M;i++)if(active[i])for(int j=0;j<M;j++)if(req[j]&&i!=j&&!E[i][j]){
   if(req[i]){cout<<"CONTRADICTION required row "<<p[i]<<"\n";return 0;}active[i]=false;change=true;break;}
  cerr<<"round "<<round<<" removed "<<reduced<<" triangle "<<tri_fail<<" clause "<<clause_fail<<" forced "<<forced<<" required "<<count(req,req+M,true)<<" active "<<count(active,active+M,true)<<" scopes "<<checks<<"\n";
  if(!change)break;
 }
 ofstream out("tripletypes.txt");out<<M<<" "<<count(req,req+M,true)<<"\n";for(int i=0;i<M;i++)out<<p[i]<<" "<<req[i]<<" "<<active[i]<<"\n";for(int i=0;i<M;i++){for(int j=0;j<M;j++)out<<E[i][j];out<<"\n";}
 cout<<"PASS triple consistency closure; required "<<count(req,req+M,true)<<" active "<<count(active,active+M,true)<<"\n";
}
