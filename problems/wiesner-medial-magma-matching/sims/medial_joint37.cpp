// Exact joint heavy-profile / A-clique / B-row-domain search for (17,6).
// Agent 37, 2026-12-09. No floating point. A feasible leaf is a relaxation only.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using H=array<uint8_t,6>; using Bits=vector<U>; using Dom=array<U,6>;
const int a=11,n=17,m=6,R=8,cap=237; int N,W;vector<H> V;vector<Bits> adj;Bits good[6][243],le[6][18];vector<array<uint8_t,64>> submass;long long nodes=0,limit=1000000,leafnodes=0;bool limited=false;
int C2(int x){return x*(x-1)/2;}
int ov(const H&x,const H&y){int s=0;for(int z=0;z<m;z++)s+=min(x[z],y[z]);return s;}
void comp(int j,int r,H&h){if(j==5){h[j]=r;V.push_back(h);return;}for(h[j]=0;h[j]<=min(r,j==0?5:r);h[j]++)comp(j+1,r-h[j],h);}
int first(Bits const&P){for(int w=0;w<(int)P.size();w++)if(P[w])return w*64+__builtin_ctzll(P[w]);return -1;}
int pop(Bits const&P){int k=0;for(U u:P)k+=__builtin_popcountll(u);return k;}
void del(Bits&P,int v){P[v/64]&=~(1ULL<<(v%64));}void setbit(Bits&P,int v){P[v/64]|=1ULL<<(v%64);}
void andeq(Bits&P,Bits const&Q){for(int w=0;w<(int)P.size();w++)P[w]&=Q[w];}
void oreq(Bits&P,Bits const&Q){for(int w=0;w<(int)P.size();w++)P[w]|=Q[w];}
struct Opt{H g; int key,M; array<uint8_t,64> mass;}; vector<Opt> opts[6][9];
void prep(){H h{};comp(0,n,h);N=V.size();W=(N+63)/64;cerr<<"N="<<N<<" W="<<W<<endl;
 vector<int> deg(N);for(int i=0;i<N;i++)for(int j=0;j<i;j++){int k=ov(V[i],V[j]);if(1<=k&&k<=R){deg[i]++;deg[j]++;}}
 vector<int> ord(N);iota(ord.begin(),ord.end(),0);stable_sort(ord.begin(),ord.end(),[&](int i,int j){return deg[i]>deg[j];});auto old=V;for(int i=0;i<N;i++)V[i]=old[ord[i]];
 submass.resize(N);for(int i=0;i<N;i++){submass[i][0]=0;for(int u=1;u<64;u++)submass[i][u]=submass[i][u&(u-1)]+V[i][__builtin_ctz(u)];}adj.assign(N,Bits(W));for(int i=0;i<N;i++)for(int j=0;j<i;j++){int k=ov(V[i],V[j]);if(1<=k&&k<=R){setbit(adj[i],j);setbit(adj[j],i);}}cerr<<"graph built"<<endl;
 for(int b=0;b<m;b++)for(int k=0;k<243;k++){H g{};int x=k,e=0;for(int z=0;z<m;z++)if(z!=b){g[z]=x%3;x/=3;e+=g[z];}good[b][k].assign(W,0);if(a-e<=2)continue;g[b]=a-e;Opt o{};o.g=g;o.key=k;for(int z=0;z<m;z++)o.M+=C2(g[z]);for(int u=1;u<64;u++)o.mass[u]=o.mass[u&(u-1)]+g[__builtin_ctz(u)];opts[b][e].push_back(o);g[0]+=m;for(int i=0;i<N;i++){int v=ov(g,V[i]);if(1<=v&&v<=R)setbit(good[b][k],i);}}
 for(int z=0;z<m;z++)for(int u=0;u<=n;u++){le[z][u].assign(W,0);for(int i=0;i<N;i++)if(V[i][z]<=u)setbit(le[z][u],i);}
}
struct Rect{int mask,k,budget;};vector<Rect> rects;
int E[6];const vector<Opt>*O[6];U compat[6][64][6];vector<int> id,sol;vector<Bits> ladj;vector<Dom> allowed;int L,LW;int M0;long long bnodes=0;
// Arc consistency: only delete a B-row option if it lacks any compatible option in another domain.
bool propagate(Dom &D,int slack){bool changed=true;while(changed){changed=false;int mi[6]={};for(int b=0;b<m;b++){if(!D[b])return false;mi[b]=1000;for(U s=D[b];s;s&=s-1)mi[b]=min(mi[b],(*O[b])[__builtin_ctzll(s)].M);}int base=accumulate(mi,mi+6,0);if(base>slack)return false;
 for(int b=0;b<m;b++){U old=D[b];for(U s=old;s;s&=s-1){int q=__builtin_ctzll(s);bool ok=base-mi[b]+(*O[b])[q].M<=slack;for(int c=0;ok&&c<m;c++)if(c!=b&&!(compat[b][q][c]&D[c]))ok=false;if(!ok)D[b]&=~(1ULL<<q);}if(!D[b])return false;if(D[b]!=old)changed=true;}}
 return true;}
int minM(Dom const&D){int tot=0;for(int b=0;b<m;b++){int v=1000;for(U s=D[b];s;s&=s-1)v=min(v,(*O[b])[__builtin_ctzll(s)].M);tot+=v;}return tot;}
int color(const Bits&P,vector<int>*verts=nullptr,vector<int>*colors=nullptr,int stop=1000,bool reverse=false){
 Bits PP=P,Q(LW);int c=0;vector<int> active;active.reserve(LW);
 while(first(PP)>=0){++c;if(!verts&&c>=stop)return c;Q=PP;active.clear();for(int w=0;w<LW;w++)if(Q[w])active.push_back(w);
  while(!active.empty()){
   int w=reverse?active.back():active.front();int v=w*64+(reverse?63-__builtin_clzll(Q[w]):__builtin_ctzll(Q[w]));
   if(verts){verts->push_back(v);colors->push_back(c);}del(PP,v);del(Q,v);
   int len=0;for(int u:active){Q[u]&=~ladj[v][u];if(Q[u])active[len++]=u;}active.resize(len);
  }
 }
 return c;
}
int deficit(int v,const Rect&r){return max(0,r.k-(int)submass[id[v]][r.mask]);}
// Check all subset-degree cuts for a complete B configuration and chosen A clique.
bool finalCuts(Dom const&D,int slack){H g[6];for(int b=0;b<m;b++)g[b]=(*O[b])[__builtin_ctzll(D[b])].g;int dsum=0;for(int mask=1;mask<63;mask++){
 int h[a],G[m];for(int i=0;i<a;i++)h[i]=submass[id[sol[i]]][mask];for(int b=0;b<m;b++){G[b]=0;for(int z=0;z<m;z++)if(mask>>z&1)G[b]+=g[b][z];}sort(h,h+a,greater<int>());sort(G,G+m,greater<int>());int hp[a+1]={};for(int i=0;i<a;i++)hp[i+1]=hp[i]+h[i];int gp[7]={};for(int i=0;i<m;i++)gp[i+1]=gp[i]+G[i];if(hp[a]<gp[m])return false;
 for(int k=1;k<=m;k++){int s=0;for(int v:h)s+=min(k,v);if(s<gp[k])return false;}
 int dl=0;for(int k=0;k<=a;k++)for(int l=0;l<=m;l++){int rhs=0,loss=0;for(int i=0;i<a;i++){rhs+=min(h[i],k+l);if(i<k&&h[i]>=k+l)loss++;}for(int i=0;i<m;i++)rhs+=min(G[i],k);if(hp[k]+gp[l]>rhs)return false;dl=max(dl,hp[k]+gp[l]-rhs+loss);}
 int mass=hp[a]-gp[m];if((dl^mass)&1)dl++;int du=min({a,mass,(int)count_if(h,h+a,[](int t){return t>0;})});if(dl>du)return false;if(!(mask&(mask-1)))dsum+=dl;
 }return dsum<=a;}
Dom witness;
bool finishB(Dom D,int slack){if(++bnodes>limit){limited=true;return false;}if(!propagate(D,slack))return false;int b=-1,k=65;for(int c=0;c<m;c++){int q=__builtin_popcountll(D[c]);if(q>1&&q<k){k=q;b=c;}}if(b<0){if(finalCuts(D,slack)){witness=D;return true;}return false;}for(U s=D[b];s;s&=s-1){Dom Q=D;Q[b]=1ULL<<__builtin_ctzll(s);if(finishB(Q,slack))return true;if(limited)return false;}return false;}
// All profile-independent rectangle costs derived from minimum possible mixed-column subset counts.
void makeRects(Dom const&D){rects.clear();for(int S=1;S<63;S++){int q[6]={};for(int b=0;b<m;b++){q[b]=1000;for(U s=D[b];s;s&=s-1)q[b]=min(q[b],(int)(*O[b])[__builtin_ctzll(s)].mass[S]);}sort(q,q+6,greater<int>());int u=0;for(int k=1;k<=6;k++){u+=q[k-1];int bud=a*k-u;if(bud<2*a)rects.push_back({S,k,bud});}}
 int k4=1,k5=1;for(int b=1;b<6;b++){k4+=11-E[b]<=4;k5+=11-E[b]<=3;}
 rects.push_back({62,14,k4+k5});rects.push_back({62,13,k5});sort(rects.begin(),rects.end(),[](auto const&u,auto const&v){return u.budget<v.budget;});}
// Relaxation of A61's exact signed-slot penalty. Incoming column counts vary,
// so minimize independently over every possible (c1,c2) type in current root domains.
const int INF=10000;
int pen[6][a][n+1];
void makePen(Dom const&D){for(int z=0;z<m;z++){
 bool types[6][6]={};types[0][0]=true;
 for(int b=0;b<m;b++)if(b!=z){bool have[3]={};for(U s=D[b];s;s&=s-1)have[(*O[b])[__builtin_ctzll(s)].g[z]]=true;bool nxt[6][6]={};for(int c1=0;c1<=5;c1++)for(int c2=0;c2<=5;c2++)if(types[c1][c2])for(int g=0;g<=2;g++)if(have[g]&&c1+(g==1)<=5&&c2+(g==2)<=5)nxt[c1+(g==1)][c2+(g==2)]=true;memcpy(types,nxt,sizeof(types));}
 for(int r=0;r<a;r++)for(int h=0;h<=n;h++)pen[z][r][h]=INF;
 for(int c1=0;c1<=5;c1++)for(int c2=0;c2<=5;c2++)if(types[c1][c2])for(int r=0;r<a;r++){
 vector<int>w;w.push_back(2*(r-(a-E[z])));w.push_back(2*(r-1));for(int s=0;s<a;s++)if(s!=r)w.push_back(r+s-6);for(int i=0;i<c1;i++)w.push_back(2*(r-1));for(int i=0;i<c2;i++)w.push_back(2*(r-2));sort(w.begin(),w.end());int base=0;for(int u:w)base+=min(0,u);int v=-base;for(int h=0;h<=(int)w.size()&&h<=n;h++){if(h>0||r>=a-E[z])pen[z][r][h]=min(pen[z][r][h],v);if(h<(int)w.size())v+=w[h];}
 }
}}
// Assign selected counts to increasing ranks in their known decreasing order;
// fill other ranks independently with any count in the remaining candidate projection.
// This relaxes the exact order of unselected counts, never strengthens it.
int rankLower(const array<unsigned,6>&pr,int k,int budget){int total=0,jmax=sol.size();for(int z=0;z<m;z++){
 int sel[a];for(int j=0;j<jmax;j++)sel[j]=V[id[sol[j]]][z];sort(sel,sel+jmax,greater<int>());int dp[a+1],nxt[a+1];fill(dp,dp+a+1,INF);dp[0]=0;
 for(int r=0;r<a;r++){int best=INF;for(unsigned q=pr[z];q;q&=q-1)best=min(best,pen[z][r][__builtin_ctz(q)]);fill(nxt,nxt+a+1,INF);for(int j=0;j<=jmax;j++)if(dp[j]<INF){if(r-j<k)nxt[j]=min(nxt[j],dp[j]+best);if(j<jmax)nxt[j+1]=min(nxt[j+1],dp[j]+pen[z][r][sel[j]]);}copy(nxt,nxt+a+1,dp);}
 total+=dp[jmax];if(total>budget)return total;
 }return total;}
// Exact integer dual certificate combining independent-class capacity,
// arbitrary rank potentials, rectangle budgets and known pair deficits.
// The subgradient updates only search for potentials; every rejection is
// from the explicit integer inequality, so convergence is unnecessary.
long long dualCalls=0,dualPrunes=0;
bool dualExclude(const vector<int>&verts,const vector<int>&colors,int c,int k,const vector<int>&bud,int rem,int rounds){
 if(c<k)return true;if(verts.empty())return false;++dualCalls;
 const int Q=16;int y[6][a]={};
 // Choose a bounded collection of the tightest rectangle budgets, based on
 // slack per possible required row. Any subset gives a valid lower bound.
 vector<int> rr;for(int r=0;r<(int)rects.size();r++)if(bud[r]<k*rects[r].k)rr.push_back(r);
 stable_sort(rr.begin(),rr.end(),[&](int i,int j){return (long long)bud[i]*rects[j].k<(long long)bud[j]*rects[i].k;});
 if(rr.size()>24)rr.resize(24);int nr=rr.size();vector<int> lam(nr,0);
 vector<array<uint8_t,24>> df(verts.size());vector<int> pd(verts.size());
 for(int j=0;j<(int)verts.size();j++){int v=verts[j];for(int r=0;r<nr;r++)df[j][r]=deficit(v,rects[rr[r]]);for(int x:sol)pd[j]+=R-ov(V[id[x]],V[id[v]]);}
 vector<int> mins(c),arg(c),ord(c);iota(ord.begin(),ord.end(),0);
 int best=-1000000000;
 for(int it=0;it<rounds;it++){
  int val[6][n+1],rk[6][n+1];int Y=0;for(int z=0;z<m;z++){for(int r=0;r<a;r++)Y+=y[z][r];for(int h=0;h<=n;h++){val[z][h]=100000000;rk[z][h]=-1;for(int r=0;r<a;r++)if(pen[z][r][h]<INF){int w=Q*pen[z][r][h]-y[z][r];if(w<val[z][h]){val[z][h]=w;rk[z][h]=r;}}}}
  int sel=0,usage[6][a]={};for(int v:sol)for(int z=0;z<m;z++){int h=V[id[v]][z];if(rk[z][h]<0)return true;sel+=val[z][h];usage[z][rk[z][h]]++;}
  fill(mins.begin(),mins.end(),100000000);fill(arg.begin(),arg.end(),-1);
  for(int j=0;j<(int)verts.size();j++){int v=verts[j],cl=colors[j]-1,w=2*Q*pd[j];bool ok=true;for(int z=0;z<m;z++){int h=V[id[v]][z];if(rk[z][h]<0){ok=false;break;}w+=val[z][h];}if(!ok)continue;for(int r=0;r<nr;r++)w+=lam[r]*df[j][r];if(w<mins[cl]){mins[cl]=w;arg[cl]=j;}}
  sort(ord.begin(),ord.end(),[&](int i,int j){return mins[i]<mins[j];});int bound=Y+sel;vector<int> use(nr,0);for(int t=0;t<k;t++){int cl=ord[t],j=arg[cl];if(j<0)return true;bound+=mins[cl];int v=verts[j];for(int z=0;z<m;z++)usage[z][rk[z][V[id[v]][z]]]++;for(int r=0;r<nr;r++)use[r]+=df[j][r];}
  for(int r=0;r<nr;r++)bound-=lam[r]*bud[rr[r]];
  if(bound>2*Q*rem){++dualPrunes;return true;}best=max(best,bound);
  // Deterministic bounded integer updates. The validity of the test does not
  // depend on step size, optimality, or any floating-point calculation.
  int step=it<8?8:it<20?4:it<40?2:1;
  for(int z=0;z<m;z++)for(int r=0;r<a;r++)y[z][r]=clamp(y[z][r]+step*(1-usage[z][r]),-4096,4096);
  for(int r=0;r<nr;r++)lam[r]=clamp(lam[r]+step*(use[r]-bud[rr[r]]),0,4096);
 }
 return false;
}
// Strong necessary bound from remaining B domains and accumulated A row deficits.
// For each subset U and each k, use the k largest of the per-column minimum g_b(U).
bool dynamicRect(Dom const&D,int left){if(sol.empty())return true;for(int S=1;S<63;S++){int q[6]={};for(int b=0;b<m;b++){q[b]=1000;for(U s=D[b];s;s&=s-1)q[b]=min(q[b],(int)(*O[b])[__builtin_ctzll(s)].mass[S]);}sort(q,q+6,greater<int>());int u=0;for(int k=1;k<=6;k++){u+=q[k-1];int s=0;for(int v:sol)s+=min(k,(int)submass[id[v]][S]);if(s+left*k<u)return false;}}return true;}
bool clique(Bits P,Dom D,int k,int slack,vector<int>&bud){if(++nodes>limit){limited=true;return false;}if(!propagate(D,slack))return false;if(k==0){++leafnodes;return finishB(D,slack);}if(pop(P)<k)return false;
 int rem=slack-minM(D);if(rem<0)return false;
 int count=0,bins[100]={};array<unsigned,6> pr{};
 for(int w=0;w<LW;w++)for(U s=P[w];s;s&=s-1){int v=w*64+__builtin_ctzll(s);int d=0;for(int x:sol)d+=R-ov(V[id[x]],V[id[v]]);bool ok=d<=rem;for(int b=0;ok&&b<m;b++)if(!(allowed[v][b]&D[b]))ok=false;for(int r=0;ok&&r<(int)bud.size();r++)if(deficit(v,rects[r])>bud[r])ok=false;if(ok){bins[d]++;count++;for(int z=0;z<m;z++)pr[z]|=1U<<V[id[v]][z];}else del(P,v);}
 if(count<k)return false;int l=k,lb=0;for(int d=0;l>0&&d<=rem;d++){int t=min(l,bins[d]);lb+=t*d;l-=t;}if(lb>rem)return false;if(rankLower(pr,k,2*(rem-lb))>2*(rem-lb))return false;
 // Try the exact independent-class bound before more expensive dynamic rectangle cuts.
 vector<int> verts,colors;int c=color(P,&verts,&colors);if(c<k)return false;
 if(k<=7&&!dynamicRect(D,k))return false;
 for(int r=0;r<(int)rects.size();r++){
  vector<int> mins(c,rects[r].k);for(int j=0;j<(int)verts.size();j++)mins[colors[j]-1]=min(mins[colors[j]-1],deficit(verts[j],rects[r]));
  int cnt[18]={};for(int j=0;j<c;j++)cnt[mins[j]]++;int l=k,lb=0;for(int u=0;l>0&&u<=rects[r].k;u++){int t=min(l,cnt[u]);lb+=t*u;l-=t;}if(lb>bud[r])return false;
 }
 if(k>=9&&dualExclude(verts,colors,c,k,bud,rem,k==a?60:12))return false;
 for(int i=(int)verts.size()-1;i>=0;i--){if(colors[i]<k)return false;int v=verts[i],d=0;for(int x:sol)d+=R-ov(V[id[x]],V[id[v]]);if(d<=rem){bool ok=true;for(int r=0;r<(int)bud.size();r++)if(deficit(v,rects[r])>bud[r])ok=false;if(ok){Dom Q=D;for(int b=0;b<m;b++)Q[b]&=allowed[v][b];if(propagate(Q,slack-d)){for(int r=0;r<(int)bud.size();r++)bud[r]-=deficit(v,rects[r]);sol.push_back(v);Bits PP=P;andeq(PP,ladj[v]);if(clique(move(PP),Q,k-1,slack-d,bud))return true;sol.pop_back();for(int r=0;r<(int)bud.size();r++)bud[r]+=deficit(v,rects[r]);if(limited)return false;}}}del(P,v);}return false;
}
// At fixed E, all options enumerated; B domains stay unchosen until necessary.
int solveDomain(Dom D){if(!propagate(D,cap))return 0;
 Bits P(W,~0ULL);if(N%64)P.back()=(1ULL<<(N%64))-1;
 for(int b=0;b<m;b++){Bits Q(W);for(U s=D[b];s;s&=s-1)oreq(Q,good[b][(*O[b])[__builtin_ctzll(s)].key]);andeq(P,Q);}
 // Count cap from possible positive mixed columns (each row gets at most one cell per column).
 for(int z=0;z<m;z++){int c=a;for(int b=0;b<m;b++){bool yes=false;for(U s=D[b];s;s&=s-1)if((*O[b])[__builtin_ctzll(s)].g[z])yes=true;c+=yes;}andeq(P,le[z][c]);}
 // Row Hall: if all options for a column have support contained in U, row H(U)>= number of such columns.
 for(int u=1;u<63;u++){int k=0;for(int b=0;b<m;b++){bool yes=true;for(U s=D[b];s;s&=s-1)if((*O[b])[__builtin_ctzll(s)].mass[u]<a)yes=false;k+=yes;}if(k)for(int w=0;w<W;w++)for(U s=P[w];s;s&=s-1){int v=w*64+__builtin_ctzll(s);if(submass[v][u]<k)del(P,v);}}
 id.clear();for(int w=0;w<W;w++)for(U s=P[w];s;s&=s-1)id.push_back(w*64+__builtin_ctzll(s));L=id.size();LW=(L+63)/64;if(L<a)return 0;
 ladj.assign(L,Bits(LW));allowed.assign(L,Dom{});
 for(int i=0;i<L;i++){int v=id[i];for(int j=0;j<i;j++)if(adj[v][id[j]/64]>>(id[j]%64)&1){setbit(ladj[i],j);setbit(ladj[j],i);}for(int b=0;b<m;b++)for(U s=D[b];s;s&=s-1){int q=__builtin_ctzll(s);if(good[b][(*O[b])[q].key][v/64]>>(v%64)&1)allowed[i][b]|=1ULL<<q;}}
 Bits Q(LW,~0ULL);if(L%64)Q.back()=(1ULL<<(L%64))-1;
 if(color(Q,nullptr,nullptr,a)<a||color(Q,nullptr,nullptr,a,true)<a)return 0;
 makeRects(D);makePen(D);vector<int>bud;for(auto r:rects)bud.push_back(r.budget);sol.clear();limited=false;bool yes=clique(move(Q),D,a,cap,bud);if(yes)return 1;if(limited)return 2;return 0;}
// Fix one B row before branching on A. The simultaneous permutations of
// nonstar labels with equal E fixing the chosen row can sort its offheavy entries.
int solve(){Dom D{};for(int b=0;b<m;b++){O[b]=&opts[b][E[b]];assert(O[b]->size()>0&&O[b]->size()<64);D[b]=(1ULL<<O[b]->size())-1;}
 for(int b=0;b<m;b++)for(int q=0;q<(int)O[b]->size();q++)for(int c=0;c<m;c++){U s=0;for(int r=0;r<(int)O[c]->size();r++)if(b==c?q==r:ov((*O[b])[q].g,(*O[c])[r].g)<=2)s|=1ULL<<r;compat[b][q][c]=s;}
 if(!propagate(D,cap))return 0;
 int b=0;for(int c=1;c<m;c++)if(E[c]>E[b])b=c;
 bool hitlimit=false;for(U s=D[b];s;s&=s-1){int q=__builtin_ctzll(s);auto &g=(*O[b])[q].g;bool canonical=true;for(int i=1;i<m;i++)for(int j=i+1;j<m;j++)if(i!=b&&j!=b&&E[i]==E[j]&&g[i]>g[j])canonical=false;if(!canonical)continue;
 Dom Q=D;Q[b]=1ULL<<q;int r=solveDomain(Q);if(r==1)return 1;if(r==2){hitlimit=true;break;}}
 return hitlimit?2:0;
}
long long np=0,ex=0,yes=0,lim=0,totalnodes=0,totalbnodes=0,from=0,to=LLONG_MAX;map<int,long long> resultE;bool one=false;
void run(){long long idx=np++;if(idx<from||idx>=to)return;nodes=bnodes=0;int r=solve();totalnodes+=nodes;totalbnodes+=bnodes;if(r==0)ex++;else if(r==1)yes++;else lim++;
 if(r){cout<< (r==1?"YES":"LIMIT")<<' '<<idx;for(int e:E)cout<<' '<<e;cout<<" domain="<<L<<" nodes="<<nodes<<" bnodes="<<bnodes<<'\n';if(r==1){for(int v:sol){for(int x:V[id[v]])cout<<x<<' ';cout<<'\n';}for(int b=0;b<m;b++){for(int x:(*O[b])[__builtin_ctzll(witness[b])].g)cout<<x<<' ';cout<<'\n';}}cout<<flush;}
 if((idx+1)%10==0)cerr<<"idx="<<idx<<" ex="<<ex<<" yes="<<yes<<" lim="<<lim<<" nodes="<<totalnodes<<" bnodes="<<totalbnodes<<" lastdomain="<<L<<endl;}
void prof(int b,int Etotal,int M,int weak){if(Etotal>21||weak>1)return;if(b==m){if(M<=cap)run();return;}for(E[b]=(b<=1?0:E[b-1]);E[b]<=8;E[b]++)prof(b+1,Etotal+E[b],M+C2(a-E[b])+max(0,E[b]-5),weak+(E[b]>=7));}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);if(argc>1)from=atoll(argv[1]);if(argc>2)to=atoll(argv[2]);if(argc>3)limit=atoll(argv[3]);prep();prof(0,0,0,0);cerr<<"FINAL profiles="<<np<<" ex="<<ex<<" yes="<<yes<<" lim="<<lim<<" nodes="<<totalnodes<<" bnodes="<<totalbnodes<<" leafnodes="<<leafnodes<<" dual="<<dualCalls<<":"<<dualPrunes<<endl;}
