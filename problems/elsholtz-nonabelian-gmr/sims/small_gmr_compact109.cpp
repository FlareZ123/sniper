#include <bits/stdc++.h>
using namespace std;
using Mask=uint32_t;using U=__uint128_t;
int pc(Mask x){return __builtin_popcount(x);}int first(Mask x){return __builtin_ctz(x);}
string dec(U x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
struct G{string name;int n;vector<vector<int>>m;vector<int>inv;G(string nm,int n):name(nm),n(n),m(n,vector<int>(n)),inv(n){}void init(){for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(m[i][j]==0)inv[i]=j;for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int c=0;c<n;c++)assert(m[m[a][b]][c]==m[a][m[b][c]]);for(int a=0;a<n;a++){assert(m[0][a]==a&&m[a][0]==a&&m[a][inv[a]]==0&&m[inv[a]][a]==0);}}};
G metacyclic(int m,int h,int a,int c=0){G g("M("+to_string(m)+","+to_string(h)+","+to_string(a)+","+to_string(c)+")",m*h);vector<int>pw(h,1);for(int i=1;i<h;i++)pw[i]=pw[i-1]*a%m;for(int i=0;i<g.n;i++)for(int j=0;j<g.n;j++){int k=i%h+j%h;g.m[i][j]=((i/h+pw[i%h]*(j/h)+(k>=h?c:0))%m)*h+k%h;}g.init();return g;}
G direct(G a,G b){G g(a.name+"x"+b.name,a.n*b.n);for(int i=0;i<g.n;i++)for(int j=0;j<g.n;j++)g.m[i][j]=a.m[i/b.n][j/b.n]*b.n+b.m[i%b.n][j%b.n];g.init();return g;}
G perm(int d,bool even){vector<vector<int>>p;vector<int>x(d);iota(x.begin(),x.end(),0);do{int inv=0;for(int i=0;i<d;i++)for(int j=i+1;j<d;j++)inv+=x[i]>x[j];if(!even||!(inv%2))p.push_back(x);}while(next_permutation(x.begin(),x.end()));G g(string(even?"A":"S")+to_string(d),p.size());map<vector<int>,int>idx;for(int i=0;i<g.n;i++)idx[p[i]]=i;for(int i=0;i<g.n;i++)for(int j=0;j<g.n;j++){for(int k=0;k<d;k++)x[k]=p[i][p[j][k]];g.m[i][j]=idx[x];}g.init();return g;}
G kleinC4(){G g("V4:C4",16);auto swap=[](int x){return (x>>1)|((x&1)<<1);};for(int i=0;i<16;i++)for(int j=0;j<16;j++)g.m[i][j]=(i/4^((i%2)?swap(j/4):j/4))*4+(i%4+j%4)%4;g.init();return g;}
G centralD8C4(){G d=metacyclic(4,2,3);G g("D8oC4",16);for(int i=0;i<16;i++)for(int j=0;j<16;j++){int k=i%2+j%2;int p=d.m[i/2][j/2];if(k>=2)p=d.m[p][4];g.m[i][j]=p*2+k%2;}g.init();return g;}
G generalizedDih3sq(){G g("Dih(C3^2)",18);for(int i=0;i<18;i++)for(int j=0;j<18;j++){int x=i/6,y=i/2%3,a=i%2,xx=j/6,yy=j/2%3,b=j%2;int sign=a?2:1;g.m[i][j]=((x+sign*xx)%3*3+(y+sign*yy)%3)*2+(a^b);}g.init();return g;}
struct DP {
 G &g;int n,B;Mask full;vector<vector<Mask>>left,right;vector<Mask>L,R,P;vector<int>li,ri,szl,szr,szp,porbit,paut;vector<vector<int>>aut,autQ,qmap;vector<int>invaut;vector<vector<U>>dp;vector<vector<uint64_t>>dp64;vector<bool>small;U pw[24][24]{};uint64_t gaps=0,cand=0,edges=0,updates=0;int cur,jcur,ps,qs;Mask p,q;int ne;Mask X[24],Y[24],Z[24];int zc[24];uint64_t XY[24];
 DP(G &g):g(g),n(g.n),B(1<<n),full(B-1),left(n,vector<Mask>(B)),right(n,vector<Mask>(B)),li(B,-1),ri(B,-1){assert(n<=22);}
 Mask mul(Mask x,Mask y){Mask z=0;if(pc(x)<=pc(y)){while(x){int a=first(x);x&=x-1;z|=left[a][y];}}else{while(y){int b=first(y);y&=y-1;z|=right[b][x];}}return z;}
 Mask apply(int ai,Mask x){Mask y=0;while(x){int a=first(x);x&=x-1;y|=1u<<aut[ai][a];}return y;}
 void makeAut(){
  vector<int>gens,word,parent,gi;auto closure=[&](vector<int> const &gen,bool store){vector<int>v{0};vector<int>par(n,-1),idx(n,-1);par[0]=0;for(int i=0;i<(int)v.size();i++)for(int j=0;j<(int)gen.size();j++){int x=g.m[v[i]][gen[j]];if(par[x]<0){par[x]=v[i];idx[x]=j;v.push_back(x);}}if(store){word=v;parent=par;gi=idx;}return (int)v.size();};
  // Greedy generating set; enumerate every possible generator image.
  while(closure(gens,false)<n){int best=-1,mx=0;for(int a=1;a<n;a++){auto t=gens;t.push_back(a);int s=closure(t,false);if(s>mx){mx=s;best=a;}}gens.push_back(best);}closure(gens,true);
  vector<int>ord(n,1);for(int a=1;a<n;a++){int x=a;while(x){ord[a]++;x=g.m[x][a];}}
  vector<int>images(gens.size());function<void(int)>rec=[&](int i){if(i<(int)gens.size()){for(int a=1;a<n;a++)if(ord[a]==ord[gens[i]]){images[i]=a;rec(i+1);}return;}vector<int>phi(n);Mask used=1;for(int j=1;j<n;j++){int x=word[j];phi[x]=g.m[phi[parent[x]]][images[gi[x]]];if(used>>phi[x]&1)return;used|=1u<<phi[x];}for(int a=0;a<n;a++)for(int b=0;b<n;b++)if(phi[g.m[a][b]]!=g.m[phi[a]][phi[b]])return;aut.push_back(phi);};rec(0);
  vector<int>id(n);iota(id.begin(),id.end(),0);auto it=find(aut.begin(),aut.end(),id);assert(it!=aut.end());iter_swap(aut.begin(),it);for(auto &a:aut){vector<int>inv(n);for(int i=0;i<n;i++)inv[a[i]]=i;auto p=find(aut.begin(),aut.end(),inv);assert(p!=aut.end());invaut.push_back(p-aut.begin());}
 }
 int qm(int i,int j){return qmap[i].empty()?j:qmap[i][j];}
 U get(int i,int j){return small[i]?U(dp64[i][j]):dp[i][j];}
 void set(int i,int j,U val){if(small[i]){assert(val<=UINT64_MAX);dp64[i][j]=(uint64_t)val;}else dp[i][j]=val;}
 void prepare(){
  for(int s=1;s<=n;s++){pw[s][0]=1;for(int j=1;j<=n;j++)pw[s][j]=pw[s][j-1]*s;}
  for(int a=0;a<n;a++)for(int x=1;x<B;x++){int b=first(x);left[a][x]=left[a][x&(x-1)]|(1u<<g.m[a][b]);right[a][x]=right[a][x&(x-1)]|(1u<<g.m[b][a]);}
  vector<Mask>lc(B),rc(B);for(int x=1;x<B;x++){Mask lm=B,rm=B;for(int a=0;a<n;a++){Mask l=left[a][x],r=right[a][x];if(l&1)lm=min(lm,l);if(r&1)rm=min(rm,r);}lc[x]=lm;rc[x]=rm;if(lm==x)L.push_back(x);if(rm==x)R.push_back(x);}
  auto cmp=[](Mask a,Mask b){return pc(a)!=pc(b)?pc(a)<pc(b):a<b;};sort(L.begin(),L.end(),cmp);sort(R.begin(),R.end(),cmp);for(int i=0;i<(int)L.size();i++){li[L[i]]=i;szl.push_back(pc(L[i]));}for(int j=0;j<(int)R.size();j++){ri[R[j]]=j;szr.push_back(pc(R[j]));}for(int x=1;x<B;x++){li[x]=li[lc[x]];ri[x]=ri[rc[x]];assert(li[x]>=0&&ri[x]>=0);}
  makeAut();int na=aut.size();autQ.assign(na,vector<int>(R.size()));for(int a=0;a<na;a++)for(int j=0;j<(int)R.size();j++)autQ[a][j]=ri[apply(a,R[j])];
  porbit.assign(L.size(),-1);paut.assign(L.size(),-1);for(int i=0;i<(int)L.size();i++)if(porbit[i]<0){int k=P.size();P.push_back(L[i]);szp.push_back(szl[i]);vector<int>stab;for(int a=0;a<na;a++){int ii=li[apply(a,L[i])];if(ii==i)stab.push_back(a);if(porbit[ii]<0){porbit[ii]=k;paut[ii]=invaut[a];}else assert(porbit[ii]==k);}assert(paut[i]==0);if(stab.size()==1){qmap.emplace_back();continue;}qmap.emplace_back(R.size(),-1);auto &qm=qmap.back();for(int j=0;j<(int)R.size();j++)if(qm[j]<0){for(int a:stab){int jj=autQ[a][j];assert(qm[jj]<0||qm[jj]==j);qm[jj]=j;}}}
  dp.resize(P.size());dp64.resize(P.size());small.resize(P.size());for(int i=1;i<(int)P.size();i++){small[i]=pw[n][szp[i]-1]<=UINT64_MAX;if(small[i])dp64[i].resize(R.size());else dp[i].resize(R.size());for(int j=1;j<(int)R.size();j++)if(qm(i,j)==j){int s=pc(mul(P[i],R[j]));if(s>szp[i]&&s>szr[j])set(i,j,U(szr[j])*pw[s][szp[i]-2]);}}
  cerr<<g.name<<" order "<<n<<" autos "<<na<<" left/right "<<L.size()<<" x "<<R.size()<<" prefix orbits "<<P.size()<<" initialized"<<endl;
 }
 inline void edge(Mask p2,Mask q1,Mask S,int t){int ps2=pc(p2),qs1=pc(q1),s=pc(S);if(ps2==ps||qs1==qs||t>=s||ps2>=s||qs1>=s)return;edges++;int ii0=li[p2],ii=porbit[ii0],jj=qm(cur,ri[q1]),jj2=qm(ii,autQ[paut[ii0]][jcur]);U from=get(cur,jj);if(!from)return;U to=from*U(t)*pw[s][ps2-ps-1];U old=get(ii,jj2);if(!old||to<old){set(ii,jj2,to);updates++;}}
 // Chosen nonidentity elements must each have a private incidence bit in P*A or A*Q.
 // Any minimal generator of these two unions has this property, and removing a
 // redundant element cannot increase t. Identity is compulsory and not tested.
 void dfs(int start,Mask p2,Mask q1,Mask S,int t,int depth,const uint64_t *priv){
  uint64_t occupied=uint64_t(p2)|(uint64_t(q1)<<n);for(int a=start;a<ne;a++){
   uint64_t own=XY[a]&~occupied;if(!own)continue;Mask pp=p2|X[a],qq=q1|Y[a];if(pp==full||qq==full)continue;uint64_t next[24];bool good=true;for(int i=0;i<depth;i++){next[i]=priv[i]&~XY[a];if(!next[i]){good=false;break;}}if(!good)continue;next[depth]=own;Mask ss=S|Z[a];int tt=max(t,zc[a]);cand++;edge(pp,qq,ss,tt);dfs(a+1,pp,qq,ss,tt,depth+1,next);
  }
 }
 bool run(){prepare();for(cur=1;cur<(int)P.size();cur++){p=P[cur];ps=szp[cur];for(jcur=1;jcur<(int)R.size();jcur++){q=R[jcur];qs=szr[jcur];if(ps+qs>n)break;if(qm(cur,jcur)!=jcur)continue;Mask S=mul(p,q);int z0=pc(S);if(z0==n)continue;gaps++;ne=0;for(int a=1;a<n;a++){Mask x=right[a][p],y=left[a][q],z=mul(x,q);if(z==full||(x==p&&y==q))continue;uint64_t xy=uint64_t(x)|(uint64_t(y)<<n);bool dup=false;for(int i=0;i<ne;i++)if(XY[i]==xy){dup=true;break;}if(dup)continue;X[ne]=x;Y[ne]=y;Z[ne]=z;zc[ne]=pc(z);XY[ne]=xy;ne++;}dfs(0,p,q,S,z0,0,nullptr);
 }
 for(int j=1;j<(int)R.size();j++)if(get(cur,j)){int s=pc(mul(p,R[j]));U num=pw[s][ps-1],den=get(cur,j)*ps;if(num>den){cout<<"FOUND "<<g.name<<" "<<dec(num)<<"/"<<dec(den)<<" prefix "<<p<<" suffix "<<R[j]<<"\n";return true;}}
 if(cur%500==0)cerr<<"  prefix "<<cur<<"/"<<P.size()<<" candidates "<<cand<<endl;
 }
 cout<<g.name<<" order "<<n<<" max 1/1 autos "<<aut.size()<<" prefix-orbits "<<P.size()<<" gaps "<<gaps<<" candidates "<<cand<<" edges "<<edges<<" improvements "<<updates<<endl;return false;}
};
int main(int argc,char **argv){int maxg=argc>1?atoi(argv[1]):14;int ming=argc>2?atoi(argv[2]):6;vector<G>gs;for(int m=3;2*m<=maxg;m++)gs.push_back(metacyclic(m,2,m-1));if(maxg>=8)gs.push_back(metacyclic(4,2,3,2));if(maxg>=12){gs.push_back(metacyclic(6,2,5,3));gs.push_back(perm(4,true));}if(maxg>=16){gs.push_back(metacyclic(8,2,7,4));gs.push_back(metacyclic(8,2,3));gs.push_back(metacyclic(8,2,5));gs.push_back(metacyclic(4,4,3));gs.push_back(direct(metacyclic(4,2,3),metacyclic(2,1,1)));gs.push_back(direct(metacyclic(4,2,3,2),metacyclic(2,1,1)));gs.push_back(kleinC4());gs.push_back(centralD8C4());}if(maxg>=18){gs.push_back(generalizedDih3sq());gs.push_back(direct(metacyclic(3,2,2),metacyclic(3,1,1)));}if(maxg>=20){gs.push_back(metacyclic(10,2,9,5));gs.push_back(metacyclic(5,4,2));}if(maxg>=21)gs.push_back(metacyclic(7,3,2));sort(gs.begin(),gs.end(),[](auto &a,auto &b){return a.n<b.n;});for(G &g:gs)if(g.n>=ming&&(argc<=3||g.name==argv[3])){DP d(g);if(d.run())return 0;}}
