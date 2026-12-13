// Coupled finite crossing search. All arithmetic is in F17.
#define main coupled_main
#include "coupled_crossing122.cpp"
#undef main
#ifndef GRAPH_LINE_CAP
#define GRAPH_LINE_CAP 6
#endif
using P=array<int,3>;using M5=array<int,5>;using V2=array<int,2>;
int dot(P a,P b){return m(a[0]*b[0]+a[1]*b[1]+a[2]*b[2]);}
P cross(P a,P b){return {m(a[1]*b[2]-a[2]*b[1]),m(a[2]*b[0]-a[0]*b[2]),m(a[0]*b[1]-a[1]*b[0])};}
P norm(P a){int i=0;while(i<3&&!a[i])i++;assert(i<3);int z=iv[a[i]];for(int &x:a)x=m(x*z);return a;}
P addp(P a,P b,int z=1){for(int i=0;i<3;i++)a[i]=m(a[i]+z*b[i]);return a;}
int dp(V2 a,V2 b){return m(a[0]*b[1]-a[1]*b[0]);}
int slope(V2 a){assert(a[0]||a[1]);return a[0]?m(a[1]*iv[a[0]]):17;}
int fac(V2 a,int d){return d==17?a[0]:m(a[1]-d*a[0]);}
V2 quotient(P q,P r){int i=0;while(!q[i])i++;return {m(r[(i+1)%3]-r[i]*iv[q[i]]*q[(i+1)%3]),m(r[(i+2)%3]-r[i]*iv[q[i]]*q[(i+2)%3])};}
struct Line{P q{},u{},v{};int pivot;bool changed=false;int a=0,c=0;E e{};Line(){} Line(P Q,const array<P,14>&U,int ix):q(Q){pivot=0;while(!q[pivot])pivot++;int b=(pivot+1)%3,d=(pivot+2)%3;u[d]=1;u[pivot]=m(-q[d]*iv[q[pivot]]);v[b]=16;v[pivot]=m(q[b]*iv[q[pivot]]);for(int j=0;j<14;j++)if(j!=ix)e[slope(quotient(q,U[j]))]++;if(!e[17]){while(!e[a])a++;E f{};for(int d=0;d<18;d++){int t=d==17?0:d==a?17:iv[m(d-a)];f[t]=e[d];}e=f;changed=true;P old=u;u=v;v=addp(old,v,a);}for(int j:e)c+=j>0;assert(e[17]);}
 V2 coord(P y)const{assert(dot(q,y)==0);int X=y[(pivot+2)%3],Y=m(-y[(pivot+1)%3]);return changed?V2{m(Y-a*X),X}:V2{X,Y};}
};
// Direct local graph enumerator. Uses Check's exact linear/quadratic system;
// stores normalized solutions rather than recomputing orbit tables.
struct Local {int n,d;vector<int>t,w;int B[18][11]{},Q[2][11][11]{},x[11]{},z[18]{};E e;vector<vector<int>>res;uint64_t nodes=0;Local(const E&e_):e(e_){assert(e[17]);for(int a=0;a<17;a++)if(!e[a]){t.push_back(a);int b=1;for(int r=0;r<17;r++)for(int k=0;k<e[r];k++)b=m(b*(a-r));assert(b);w.push_back(b);}n=t.size();d=n-5;assert(d>0);for(int j=0;j<d;j++){B[j+5][j]=1;for(int i=2;i<=4;i++){int l=1;for(int k=2;k<=4;k++)if(k!=i)l=m(l*(t[j+5]-t[k])*iv[m(t[i]-t[k])]);B[i][j]=m(-w[j+5]*l*iv[w[i]]);}}for(int j=0;j<d;j++)for(int k=j;k<d;k++)for(int a=0;a<2;a++){int s=0;for(int i=0;i<n;i++)s+=w[i]*(a?t[i]:1)*B[i][j]*B[i][k];Q[a][j][k]=m((j==k?1:2)*s);}}
 void actual(){int s=0;for(int i=0;i<n;i++){int a=0;for(int j=0;j<d;j++)a+=B[i][j]*x[j];z[i]=m(a);s+=w[i]*z[i]*z[i]*z[i];}if(m(s))return;for(int i=0;i<n;i++){int cnt[17]{};for(int j=i+1;j<n;j++){int a=m((z[j]-z[i])*iv[m(t[j]-t[i])]);if(++cnt[a]>=GRAPH_LINE_CAP)return;}}res.emplace_back(z,z+n);}
 void last(){nodes++;int A[2]={},C[2]={},D[2]={};for(int a=0;a<2;a++){A[a]=Q[a][d-1][d-1];int c=0,b=0;for(int j=0;j<d-1;j++){b+=Q[a][j][d-1]*x[j];for(int k=j;k<d-1;k++)c+=Q[a][j][k]*x[j]*x[k];}C[a]=m(c);D[a]=m(b);}for(int j=0;j<17;j++){if(m(A[0]*j*j+D[0]*j+C[0])||m(A[1]*j*j+D[1]*j+C[1]))continue;x[d-1]=j;actual();}}
 void dfs(int j,bool chosen){if(j==d-1){if(chosen){last();return;}x[j]=1;nodes++;if(Q[0][j][j]||Q[1][j][j])return;actual();return;}if(!chosen){x[j]=0;dfs(j+1,false);x[j]=1;dfs(j+1,true);}else for(int k=0;k<17;k++){x[j]=k;dfs(j+1,true);}}
};
// Evaluate homogeneous interpolants R_0...R_4 at any projective base
// representative. g=13-c. For infinity use coefficient of t^(g+j).
using Pol=array<int,16>;struct Raw{array<Pol,5> R{};vector<int> z;};
Raw interpolate(const E&e,const vector<int>&z){vector<int>T;for(int t=0;t<17;t++)if(!e[t])T.push_back(t);int n=T.size(),g=13-(18-n);assert(g>=0&&g+4==n-1&&n==(int)z.size());Raw obj{};obj.z=z;auto &R=obj.R;for(int i=0;i<n;i++){int a=T[i],G=1,den=1,k=0;Pol L{};L[0]=1;for(int t=0;t<17;t++)for(int j=1;j<e[t];j++)G=m(G*(a-t));for(int j=0;j<n;j++)if(j!=i){int b=T[j];den=m(den*(a-b));for(int u=k+1;u>=0;u--)L[u]=m((u?L[u-1]:0)-b*L[u]);k++;}int C=m(G*iv[den]);for(int j=0;j<=4;j++)for(int u=0;u<n;u++)R[j][u]=m(R[j][u]+C*pw[z[i]][j]*L[u]);}for(int j=0;j<=4;j++)for(int u=g+j+1;u<n;u++)assert(!R[j][u]);return obj;}
int pp(int a,int k){int b=1;while(k--)b=m(b*a);return b;}
M5 eval(const Raw&R,int g,V2 y){M5 out{};for(int j=0;j<=4;j++)for(int k=0;k<=g+j;k++)out[j]=m(out[j]+R.R[j][k]*pp(y[0],g+j-k)*pp(y[1],k));return out;}
M5 affine(M5 a,int l,int d){static const int B[5][5]={{1},{1,1},{1,2,1},{1,3,3,1},{1,4,6,4,1}};M5 b{};for(int j=0;j<=4;j++)for(int k=0;k<=j;k++)b[j]=m(b[j]+B[j][k]*pw[l][k]*pw[d][j-k]*a[k]);return b;}
bool actual2(M5 a){assert(a[0]==2);int c=m(a[1]*9);a=affine(a,1,m(-c));if(a[3])return false;int d=m(a[2]*9);if(!d||m(a[4]*9-d*d))return false;for(int s=1;s<17;s++)if(s*s%17==d)return true;return false;}
struct Rel{vector<uint16_t>ok;bool has(int l,int d)const{return binary_search(ok.begin(),ok.end(),17*l+d);}};
Rel compare(M5 a,M5 b,bool multi){Rel r;assert(a[0]==b[0]&&a[0]==(multi?0:1));if(multi){int i=1,j=1;while(i<=4&&!a[i])i++;while(j<=4&&!b[j])j++;if(i!=j)return r;if(i==5){for(int l=1;l<17;l++)for(int d=0;d<17;d++)r.ok.push_back(17*l+d);return r;}for(int l=1;l<17;l++)if(m(pw[l][i]*b[i])==a[i]){if(i==4){for(int d=0;d<17;d++)r.ok.push_back(17*l+d);}else{int d=m((a[i+1]-pw[l][i+1]*b[i+1])*iv[m((i+1)*a[i])]);if(affine(b,l,d)==a)r.ok.push_back(17*l+d);}}return r;}
 int A=a[1],B=b[1];a=affine(a,1,m(-A));b=affine(b,1,m(-B));bool square[17]{};for(int i=1;i<17;i++)square[i*i%17]=true;for(int l=1;l<17;l++){int u=a[2],v=a[3],w=a[4],U=m(b[2]*pw[l][2]),V=m(b[3]*pw[l][3]),W=m(b[4]*pw[l][4]);int C=m(3*(u-U)),D=m(v+V);int lo=0,hi=16;if(C){lo=hi=m(-D*iv[C]);}else if(D)continue;for(int h=lo;h<=hi;h++){int h2=m(h*h);int s2=m(u+U+2*h2);if(!square[m(s2*9)])continue;int s4=m(w+W+4*h*(v-V)+6*h2*(u+U)+2*h2*h2);if(m(2*s4-s2*s2))continue;int d=m(A-l*B-2*h);r.ok.push_back(17*l+d);}}sort(r.ok.begin(),r.ok.end());return r;}
map<E,vector<Raw>> cache;uint64_t prefixes=0;
const vector<Raw>&catalog(const Line&L){auto it=cache.find(L.e);if(it!=cache.end())return it->second;Local C(L.e);C.dfs(0,false);prefixes+=C.nodes;vector<Raw>R;for(auto&z:C.res)R.push_back(interpolate(L.e,z));return cache.emplace(L.e,move(R)).first->second;}
struct Cross{V2 coord;bool multi;vector<M5>mom;};
struct State{int f,l;V2 sh;};
struct Site{P y;vector<int> J;vector<vector<int>> weights;int h,pivot;};
int capcheck(const vector<P>&S,bool complete){for(int i=0;i<(int)S.size();i++){int ct[18]{};for(int j=i+1;j<(int)S.size();j++)if(++ct[slope(quotient(S[i],S[j]))]>=GRAPH_LINE_CAP)return false;}if(complete){assert(S.size()==31);for(int a=0;a<17;a++)for(int b=0;b<17;b++){P l{1,a,b};bool ok=false;for(auto p:S)if(!dot(l,p)){ok=true;break;}if(!ok)return false;}for(int b=0;b<17;b++){P l{0,1,b};bool ok=false;for(auto p:S)if(!dot(l,p)){ok=true;break;}if(!ok)return false;}bool ok=false;for(auto p:S)if(!p[2])ok=true;if(!ok)return false;}return true;}

int lower=7;
struct CSP{array<P,14>U;array<Line,14>L;vector<int>ids;Cross C[14][14];const vector<Raw>*cat[14]{};map<pair<int,int>,Rel> edge[14][14];State a[14]{};bool set[14]{};vector<Site>sites;vector<P> base[14];uint64_t nodes=0,limit;bool cut=false;int n;bool empty=false;
 CSP(array<P,14>u,uint64_t limit_):U(u),limit(limit_){for(int i=0;i<14;i++){L[i]=Line(U[i],U,i);if(L[i].c>=lower&&L[i].c<=10){ids.push_back(i);cat[i]=&catalog(L[i]);if(cat[i]->empty())empty=true;}}n=ids.size();if(empty)return;
 // Only sites with all participants in the catalog can be reconstructed.
 for(int i:ids)for(int t=0;t<17;t++)if(!L[i].e[t])base[i].push_back(addp(L[i].u,L[i].v,t));
 map<P,vector<int>> M;for(int i=0;i<14;i++)for(int j=i+1;j<14;j++){P y=norm(cross(U[i],U[j]));if(M.count(y))continue;for(int k=0;k<14;k++)if(!dot(U[k],y))M[y].push_back(k);}
 for(auto&[y,J]:M){bool all=true;for(int i:J)if(!cat[i])all=false;if(!all)continue;Site S;S.y=y;S.J=J;S.h=J.size();S.pivot=0;while(!y[S.pivot])S.pivot++;assert(y[S.pivot]==1);int D=1;for(int i=0;i<14;i++)if(dot(U[i],y))D=m(D*dot(U[i],y));assert(D);for(int i:J){vector<int>w;for(auto p:base[i]){int z=iv[D];for(int j=0;j<14;j++)if(dot(U[j],y))z=m(z*dot(U[j],p));assert(z);w.push_back(z);}S.weights.push_back(w);}sites.push_back(move(S));}
 for(int i:ids)for(int j:ids)if(i!=j){P y=norm(cross(U[i],U[j]));vector<int>J;for(int k=0;k<14;k++)if(!dot(U[k],y))J.push_back(k);int h=J.size();assert(h>=2);auto&c=C[i][j];c.coord=L[i].coord(y);c.multi=h>2;int d=slope(c.coord);assert(L[i].e[d]==h-1);int factor=1;if(h==2){for(int t=0;t<18;t++)for(int k=1;k<L[i].e[t];k++)factor=m(factor*fac(c.coord,t));}
 else{P v=c.coord[0]?L[i].v:L[i].u;V2 b=L[i].coord(v);for(int t=0;t<18;t++)for(int k=1;k<L[i].e[t];k++)factor=m(factor*fac(t==d?b:c.coord,t));int D=1;for(int k:J)if(k!=i){V2 z=L[k].coord(y);P w=z[0]?L[k].v:L[k].u;D=m(D*dp(quotient(y,v),quotient(y,w)));}assert(D);factor=m(factor*iv[D]);}assert(factor);int s=iv[factor];for(auto&R:*cat[i]){M5 z=eval(R,13-L[i].c,c.coord);for(int &v:z)v=m(v*s);assert(z[0]==(h==2));c.mom.push_back(z);}}
 }
 const Rel& get(int i,int j,int f,int g){auto&E=edge[i][j];auto key=make_pair(f,g);auto it=E.find(key);if(it!=E.end())return it->second;return E.emplace(key,compare(C[i][j].mom[f],C[j][i].mom[g],C[i][j].multi)).first->second;}
 int val(State a,V2 p){return m(a.sh[0]*p[0]+a.sh[1]*p[1]);}
 bool compat(int i,State b,int j){const State&t=a[j];int l=m(b.l*iv[t.l]),d=m((val(b,C[i][j].coord)-val(t,C[j][i].coord))*iv[t.l]);return get(j,i,t.f,b.f).has(l,d);}
 vector<State> choices(int i){vector<int>js;for(int j:ids)if(set[j])js.push_back(j);assert(!js.empty());int j=js[0],k=-1;V2 p=C[i][j].coord;for(int z:js)if(dp(p,C[i][z].coord)){k=z;break;}vector<State>out;auto &x=a[j];int Y=val(x,C[j][i].coord);for(int f=0;f<(int)cat[i]->size();f++)for(auto rd:get(j,i,x.f,f).ok){int r=rd/17,d=rd%17;int l=m(r*x.l),y=m(Y+x.l*d);if(k>=0){V2 q=C[i][k].coord;int D=iv[dp(p,q)],Y2=val(a[k],C[k][i].coord);auto&rr=get(k,i,a[k].f,f);int r2=m(l*iv[a[k].l]);for(int d2=0;d2<17;d2++)if(rr.has(r2,d2)){int z=m(Y2+a[k].l*d2);State b{f,l,{m(D*(y*q[1]-p[1]*z)),m(D*(p[0]*z-y*q[0]))}};bool ok=true;for(int u:js)if(u!=j&&u!=k&&!compat(i,b,u)){ok=false;break;}if(ok)out.push_back(b);}}else for(int t=0;t<17;t++){State b{f,l,p[0]?V2{m((y-p[1]*t)*iv[p[0]]),t}:V2{t,m(y*iv[p[1]])}};bool ok=true;for(int u:js)if(u!=j&&!compat(i,b,u)){ok=false;break;}if(ok)out.push_back(b);}}return out;}
 // Reconstruct h rational, distinct heights from isolated crossing moments.
 // Check all homogeneous moments up to degree h+2 at each completed crossing.
 bool reconstruct(const Site&s,const array<vector<int>,14>&z,vector<int>&roots){int d=s.h+2;int M[9]{};for(int k=0;k<(int)s.J.size();k++){int i=s.J[k];for(int x=0;x<(int)base[i].size();x++)for(int j=0;j<=d;j++)M[j]=m(M[j]-s.weights[k][x]*pp(z[i][x],j)*pp(base[i][x][s.pivot],d-j));}if(M[0]!=s.h)return false;int C[7]{};C[0]=1;for(int j=1;j<=s.h;j++){int t=0;for(int k=1;k<=j;k++)t=m(t+C[j-k]*M[k]);C[j]=m(-t*iv[j]);}for(int x=0;x<17;x++){int y=1;for(int j=1;j<=s.h;j++)y=m(y*x+C[j]);if(!y)roots.push_back(x);}if((int)roots.size()!=s.h)return false;for(int j=0;j<=d;j++){int v=0;for(int x:roots)v=m(v+pp(x,j));if(v!=M[j])return false;}
 if(s.h>2){for(int a=0;a<=d;a++)for(int b=0;b<=d-a;b++)for(int j=0;j<=d-a-b;j++)if(a+b){int tot=0;for(int k=0;k<(int)s.J.size();k++){int i=s.J[k];for(int x=0;x<(int)base[i].size();x++){auto y=base[i][x];auto q=quotient(s.y,y);tot=m(tot+s.weights[k][x]*pp(q[0],a)*pp(q[1],b)*pp(z[i][x],j)*pp(y[s.pivot],d-a-b-j));}}if(tot)return false;}}
 return true;}
 bool partial(){array<vector<int>,14>z;array<vector<P>,14>pts;for(int i:ids)if(set[i]){auto&g=(*cat[i])[a[i].f];for(int j=0;j<(int)base[i].size();j++){auto v=L[i].coord(base[i][j]);int h=m(a[i].l*g.z[j]+val(a[i],v));z[i].push_back(h);pts[i].push_back({v[0],v[1],h});}}
 for(auto&s:sites){bool all=true;for(int i:s.J)if(!set[i])all=false;if(!all)continue;vector<int>roots;if(!reconstruct(s,z,roots))return false;for(int i:s.J){auto v=L[i].coord(s.y);for(int h:roots)pts[i].push_back({v[0],v[1],h});}}
 for(int i:ids)if(set[i]&&!capcheck(pts[i],pts[i].size()==31))return false;return true;}
 bool dfs(int depth){if(++nodes>limit){cut=true;return true;}if(depth==n)return true;int best=-1;vector<State>opts;for(int i:ids)if(!set[i]){auto z=choices(i);if(z.empty())return false;if(best<0||z.size()<opts.size()){best=i;opts=move(z);}if(opts.size()==1)break;}assert(best>=0);set[best]=true;for(auto s:opts){a[best]=s;if(partial()&&dfs(depth+1))return true;}set[best]=false;return false;}
 bool solve(){if(empty)return false;if(n<2)return true;int i=*min_element(ids.begin(),ids.end(),[&](int a,int b){return cat[a]->size()<cat[b]->size();});set[i]=true;for(int f=0;f<(int)cat[i]->size();f++){a[i]={f,1,{0,0}};if(partial()&&dfs(1))return true;}return false;}
};
#ifndef MULTISECANT_LIBRARY
int main(int argc,char**argv){prep();int start=argc>1?atoi(argv[1]):0,stop=argc>2?atoi(argv[2]):5;uint64_t limit=argc>3?atoll(argv[3]):1000000;lower=argc>4?atoi(argv[4]):7;assert(0<=start&&start<=stop&&stop<=5&&3<=lower&&lower<=10);string row;long long stat[5][5]{};uint64_t nodes=0;while(getline(cin,row)){istringstream s(row);int k,o;array<int,8>S;Mask mask;s>>k;for(int&u:S)s>>u;s>>mask>>o;assert(s&&__builtin_popcount(mask)==12);if(k<start||k>=stop)continue;array<P,14>U;for(int i=0;i<8;i++)U[i]={S[i]/17,S[i]%17,1};int ix=8;for(int d=0;d<18;d++)if(!(mask&(1u<<d)))U[ix++]=d==17?P{1,0,0}:P{m(-d),1,0};assert(ix==14);CSP C(U,limit);bool ok=C.solve();nodes+=C.nodes;stat[k][0]++;stat[k][1]+=C.n<2;stat[k][2]+=!ok;stat[k][3]+=C.cut;stat[k][4]+=ok&&!C.cut;if(ok)cout<<row<<" high="<<C.n<<" nodes="<<C.nodes<<" cut="<<C.cut<<'\n';}for(int k=0;k<5;k++){cerr<<k;for(long long s:stat[k])cerr<<' '<<s;cerr<<'\n';}cerr<<"catalog="<<cache.size()<<" prefixes="<<prefixes<<" search nodes="<<nodes<<'\n';return 0;}
#endif
