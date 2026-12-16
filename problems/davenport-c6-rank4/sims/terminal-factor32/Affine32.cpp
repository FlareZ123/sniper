// Exact quotient-profile solver with affine target projection and moment caching.
// Independent terminal search: never enumerate the admissible target cubics.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <memory>
#include <numeric>
#include <set>
#include <sstream>
#include <vector>
using namespace std;
using V=array<int,4>; using Poly=array<int,20>; using U=uint64_t;
const int p5[]={1,5,25,125,625}, inv[]={0,1,3,2,4};
int md(int x){x%=5;return x<0?x+5:x;}
V dec(int x){V a{};for(int &v:a){v=x%5;x/=5;}return a;}
int enc(V a){int r=0;for(int j=0;j<4;j++)r+=md(a[j])*p5[j];return r;}
V plusv(V a,const V&b,int c=1){for(int j=0;j<4;j++)a[j]=md(a[j]+c*b[j]);return a;}
int norm(int a){V v=dec(a);for(int x:v)if(x){for(int&z:v)z=md(z*inv[x]);return enc(v);}return 0;}
int project(int a,int d){V v=dec(a),u=dec(d),w{};int j=0;while(!u[j])j++;assert(u[j]==1);int k=0;for(int i=0;i<4;i++)if(i!=j)w[k++]=md(v[i]-v[j]*u[i]);w[3]=v[j];return enc(w);}
vector<int> mons[17],slices[5],mons3[13],kernel;int ind[625],ind3[125],deg[625],next3[125][3],covidx[20][4];V ex[625];
void setup(){
 for(int m=0;m<625;m++){ex[m]=dec(m);deg[m]=accumulate(ex[m].begin(),ex[m].end(),0);ind[m]=mons[deg[m]].size();mons[deg[m]].push_back(m);if(m<125){ind3[m]=mons3[deg[m]].size();mons3[deg[m]].push_back(m);for(int j=0;j<3;j++)next3[m][j]=ex[m][j]<4?m+p5[j]:-1;}if(deg[m]==13)slices[ex[m][3]].push_back(ind[m]);}
 assert(mons[13].size()==20);for(int i=0;i<20;i++)for(int j=0;j<4;j++){int a=624-p5[j],b=mons[13][i];bool ok=true;for(int h=0;h<4;h++)if(ex[a][h]<ex[b][h])ok=false;covidx[i][j]=ok?a-b:-1;if(ok)assert(deg[a-b]==2);}
 for(int m=0;m<4096;m++){int t=0;for(int j=0;j<12;j++)if(m>>j&1)t^=j+4;if(!t)kernel.push_back(m);}assert(kernel.size()==256);
}
using Row=array<int,25>;
// Last entry is RHS; 0..19 = coefficients of P, 20..23 = coefficients of Q_1.
int dot(const Row&r,const Poly&p){int x=0;for(int i=0;i<20;i++)x+=r[i]*p[i];return md(x);}
int dot(const Poly&a,const Poly&b){int x=0;for(int i=0;i<20;i++)x+=a[i]*b[i];return md(x);}
bool nz(const Poly&p){for(int x:p)if(x)return true;return false;}
void addpoly(Poly&a,const Poly&b,int c){if(c)for(int i=0;i<20;i++)a[i]=md(a[i]+c*b[i]);}
void addrow(Row&a,const Row&b,int c){for(int i=0;i<25;i++)a[i]=md(a[i]+c*b[i]);}
void scale(Row&a,int c){for(int&i:a)i=md(i*c);}
struct EqBasis{
 array<Row,24> a{};array<bool,24> used{};bool impossible=false;
 void insert(Row r){for(int i=0;i<24;i++)if(r[i]){if(!used[i]){scale(r,inv[r[i]]);a[i]=r;used[i]=true;return;}addrow(r,a[i],-r[i]);}if(r[24])impossible=true;}
 vector<Row> rows()const{vector<Row> q;for(int i=0;i<24;i++)if(used[i])q.push_back(a[i]);if(impossible){Row r{};r[24]=1;q.push_back(r);}return q;}
};
vector<Row> moments(const array<int,12>&y){
 EqBasis A;for(int mask:kernel){V v{};for(int g=0;g<12;g++)v=plusv(v,ex[y[g]],3*(1-2*(mask>>g&1)));Row r{};
 for(int i=0;i<20;i++){int b=624-mons[13][i],z=1;for(int j=0;j<4;j++)for(int k=1;k<=ex[b][j];k++)z=md(z*v[j]*inv[k]);r[i]=z;}for(int j=0;j<4;j++)r[20+j]=v[j];r[24]=mask==0?1:mask==4095?4:0;A.insert(r);}
 return A.rows();
}
struct Basis{
 array<Poly,20> a{};array<bool,20> used{};
 void insert(Poly p){for(int i=0;i<20;i++)if(p[i]){if(!used[i]){int c=inv[p[i]];for(int&v:p)v=md(v*c);
 a[i]=p;used[i]=true;return;}addpoly(p,a[i],-p[i]);}}
 vector<Poly> rows()const{vector<Poly> r;for(int i=0;i<20;i++)if(used[i])r.push_back(a[i]);return r;}
};
using M=vector<vector<int>>;
struct Lin{
 int n,rank=0;M a,e;vector<int> pivot,free;
 Lin(M A,int N):n(N),a(move(A)),e(a.size(),vector<int>(a.size())){int m=a.size();for(int i=0;i<m;i++)e[i][i]=1;for(int j=0;j<n;j++){int k=rank;while(k<m&&!a[k][j])k++;if(k==m){free.push_back(j);continue;}swap(a[k],a[rank]);swap(e[k],e[rank]);int c=inv[a[rank][j]];for(int&v:a[rank])v=md(v*c);for(int&v:e[rank])v=md(v*c);for(int i=0;i<m;i++)if(i!=rank&&a[i][j]){c=5-a[i][j];for(int h=0;h<n;h++)a[i][h]=md(a[i][h]+c*a[rank][h]);for(int h=0;h<m;h++)e[i][h]=md(e[i][h]+c*e[rank][h]);}pivot.push_back(j);rank++;}}
 template<class F> void solve(const vector<int>&b,const vector<int>&mask,F fun)const{int m=a.size();assert((int)b.size()==m&&(int)mask.size()==n);vector<int> rhs(m),v(n);for(int i=0;i<m;i++){for(int j=0;j<m;j++)rhs[i]+=e[i][j]*b[j];rhs[i]=md(rhs[i]);if(i>=rank&&rhs[i])return;}auto dfs=[&](auto&&self,int h)->void{if(h==(int)free.size()){for(int i=0;i<rank;i++){int q=rhs[i];for(int j:free)q-=a[i][j]*v[j];v[pivot[i]]=md(q);if(!(mask[pivot[i]]>>v[pivot[i]]&1))return;}fun(v);return;}int j=free[h];for(int t=0;t<5;t++)if(mask[j]>>t&1){v[j]=t;self(self,h+1);}};dfs(dfs,0);}
};
struct Group{
 V u;vector<int> lifts;array<array<array<uint8_t,125>,4>,9> mask{};array<bool,9> possible{};int cap=0;
 void prepare(){int limit=(enc(u)==0||lifts.size()==1)?4:8;array<int,5> e{};e[0]=1;auto rec=[&](auto&&self,int j,int n,array<int,5> z)->void{if(j==(int)lifts.size()){possible[n]=true;cap=max(cap,n);int prefix=0;for(int r=1;r<=4;r++){mask[n][r-1][prefix]|=uint8_t(1u<<z[r]);prefix+=p5[r-1]*z[r];}return;}int t=lifts[j];for(int k=0;k<=min(4,limit-n);k++){self(self,j+1,n+k,z);for(int r=4;r>=1;r--)z[r]=md(z[r]+t*z[r-1]);}};rec(rec,0,0,e);}
};
vector<int> mul3(vector<int> a,int n,const V&b,int times){for(int t=0;t<times;t++,n++){assert(n<12);vector<int>s(mons3[n+1].size());for(int i=0;i<(int)a.size();i++)if(a[i])for(int j=0;j<3;j++)if(b[j]&&next3[mons3[n][i]][j]>=0){int k=ind3[next3[mons3[n][i]][j]];s[k]=md(s[k]+a[i]*b[j]);}a=move(s);}return a;}
struct Term{vector<int> r;int k,mx;Poly w;};
// Eliminate an unknown scalar whose column is the evaluation of each row by f.
// The remaining equations are exactly the compatibility conditions for that scalar.
template<class F>void eliminate(vector<Row>&r,F f){int p=0;while(p<(int)r.size()&&!f(r[p]))p++;if(p==(int)r.size())return;Row x=r[p];r.erase(r.begin()+p);int c=inv[f(x)];scale(x,c);for(Row&y:r){int b=f(y);if(b)addrow(y,x,-b);}}
struct Projected{
 array<vector<Row>,5> eq;
 Projected(vector<Row> r,const array<vector<Poly>,5>&sp,bool freeL){if(freeL)for(int j=20;j<24;j++)eliminate(r,[&](const Row&x){return x[j];});for(int k=4;k>=1;k--){eq[k]=r;for(const Poly&w:sp[k])eliminate(r,[&](const Row&x){return dot(x,w);});}eq[0]=r;}
 bool holds(int k,const Poly&p)const{for(const Row&r:eq[k])if(dot(r,p)!=r[24])return false;return true;}
};
struct Stats{U profiles=0,terms=0,profilesPass=0,moments=0,stage[4]={},survivors=0;void merge(const Stats&s){profiles+=s.profiles;terms+=s.terms;profilesPass+=s.profilesPass;moments+=s.moments;survivors+=s.survivors;for(int k=0;k<4;k++)stage[k]+=s.stage[k];}};
struct MomentSystem{Projected p;array<unique_ptr<Lin>,5> lin;MomentSystem(Projected q):p(move(q)){};};
struct Search{
 vector<Group> g;vector<Row> eq;V S;vector<int> counts,act,code;array<vector<Term>,5> terms;array<vector<Poly>,5> W,sp;array<Basis,5> basis;Stats st;vector<array<array<uint8_t,125>,14>> reach;bool found=false;int id;
 void build(int j,int n,int k,const vector<int>&p,vector<int>&r){if(none_of(p.begin(),p.end(),[](int x){return x!=0;}))return;if(j==(int)act.size()){assert(n+k==13&&k>=1&&k<=4);Poly w{};for(int i=0;i<(int)p.size();i++)w[ind[mons3[n][i]+125*k]]=p[i];basis[k].insert(w);int mx=*max_element(r.begin(),r.end());if(mx==k){int h=find(r.begin(),r.end(),k)-r.begin();addpoly(W[k][h],w,1);}else terms[k].push_back({r,k,mx,w});st.terms++;return;}int h=act[j],c=counts[h];for(int a=max(0,c-4);a<=min(c,4-k);a++){if(n+c-a>12)continue;r[j]=a;auto q=mul3(p,n,g[h].u,c-a);build(j+1,n+c-a,k+a,q,r);}}
 Poly constant(int k,const Poly&prev)const{Poly p=prev;for(const auto&w:terms[k]){int c=1;for(int j=0;j<(int)act.size();j++)if(w.r[j])c=md(c*(code[j]/p5[w.r[j]-1]%5));addpoly(p,w.w,c);}return p;}
 vector<int> masks(int k)const{vector<int> m;for(int j=0;j<(int)act.size();j++){int h=act[j];m.push_back(g[h].mask[counts[h]][k-1][code[j]]);}return m;}
 unique_ptr<Lin> system(const Projected&p,int k,bool total){M a;for(const Row&r:p.eq[k]){vector<int>x;for(const Poly&w:W[k])x.push_back(dot(r,w));a.push_back(move(x));}if(total)a.push_back(vector<int>(act.size(),1));return make_unique<Lin>(move(a),act.size());}
 vector<int> rhs(const Projected&p,int k,const Poly&prev)const{vector<int>b;for(const Row&r:p.eq[k])b.push_back(md(r[24]-dot(r,prev)));return b;}
 template<class F>void step(const Projected&p,const Lin&l,int k,const Poly&prev,int extra,F f){Poly q=constant(k,prev);auto b=rhs(p,k,q);if(extra>=0)b.push_back(extra);auto m=masks(k);for(int z:m)if(!z)return;l.solve(b,m,[&](const vector<int>&v){Poly t=q;for(int j=0;j<(int)v.size();j++){code[j]+=p5[k-1]*v[j];addpoly(t,W[k][j],v[j]);}st.stage[k-1]++;f(t);for(int j=0;j<(int)v.size();j++)code[j]-=p5[k-1]*v[j];});}
 void test(){
  st.profiles++;act.clear();for(int j=0;j<(int)g.size();j++)if(counts[j])act.push_back(j);int n=act.size();for(int k=1;k<=4;k++){terms[k].clear();W[k].assign(n,Poly{});basis[k]=Basis{};}vector<int>r(n);build(0,0,0,{1},r);for(int k=1;k<=4;k++)sp[k]=basis[k].rows();
  Projected free(eq,sp,true);Poly zero{};if(!free.holds(0,zero))return;st.profilesPass++;auto L1=system(free,1,true);code.assign(n,0);array<int,125> m0{};for(int h:act)for(int i=0;i<3;i++)for(int j=0;j<3;j++){int m=p5[i]+p5[j];m0[m]=md(m0[m]+counts[h]*g[h].u[i]*g[h].u[j]);}
  map<int,unique_ptr<MomentSystem>> cache;
  step(free,*L1,1,zero,S[3],[&](const Poly&p1){
   V m1{};int squares=0;for(int j=0;j<n;j++){int e=code[j]%5;squares=md(squares+e*e);m1=plusv(m1,g[act[j]].u,2*e);}assert(m1[3]==0);
   for(int m2=0;m2<5;m2++){int key=enc(m1)+125*m2;auto&ptr=cache[key];if(!ptr){array<int,625>M{};copy(m0.begin(),m0.end(),M.begin());for(int j=0;j<3;j++)M[125+p5[j]]=m1[j];M[250]=m2;
      vector<Row>e=eq;for(Row&row:e){for(int i=0;i<20;i++)for(int j=0;j<4;j++)if(covidx[i][j]>=0)row[i]=md(row[i]+4*row[20+j]*M[covidx[i][j]]);for(int j=20;j<24;j++)row[j]=0;}
      ptr=make_unique<MomentSystem>(Projected(move(e),sp,false));st.moments++;}
    auto&t=*ptr;if(!t.p.holds(1,p1))continue;if(!t.lin[2])t.lin[2]=system(t.p,2,true);
    step(t.p,*t.lin[2],2,p1,md(3*(squares-m2)),[&](const Poly&p2){if(!t.lin[3])t.lin[3]=system(t.p,3,false);
     step(t.p,*t.lin[3],3,p2,-1,[&](const Poly&p3){if(!t.lin[4])t.lin[4]=system(t.p,4,false);
      step(t.p,*t.lin[4],4,p3,-1,[&](const Poly&p4){assert(nz(p4));st.survivors++;found=true;});});});
   }
  });
 }
 void rec(int j,int n,int s,int headroom){if(headroom<0||!reach[j][n][s])return;if(j==(int)g.size()){assert(n==0&&s==0);test();return;}for(int k=0;k<=min(n,g[j].cap);k++)if(g[j].possible[k]){counts[j]=k;int w=enc(plusv(dec(s),g[j].u,-k));rec(j+1,n-k,w,headroom-max(0,k-4));}}
 void run(){int k=g.size();counts.resize(k);reach.resize(k+1);reach[k][0][0]=1;for(int j=k-1;j>=0;j--)for(int n=0;n<=13;n++)for(int s=0;s<125;s++)if(reach[j+1][n][s])for(int c=0;c<=min(13-n,g[j].cap);c++)if(g[j].possible[c])reach[j][n+c][enc(plusv(dec(s),g[j].u,c))]=1;rec(0,13,enc(S)%125,4);}
};
void print(const Stats&s,ostream&o){o<<s.profiles<<" "<<s.terms<<" "<<s.profilesPass<<" "<<s.moments;for(U x:s.stage)o<<" "<<x;o<<" "<<s.survivors;}
int main(int argc,char**argv){setup();assert(argc>=3);ifstream f(argv[1]),d(argv[2]);assert(f&&d);int start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):522,group_limit=argc>5?atoi(argv[5]):10;assert(group_limit>=0&&group_limit<=125);set<int> selected;if(argc>6){ifstream ids(argv[6]);assert(ids);for(int i;ids>>i;)selected.insert(i);assert(!selected.empty());}string a,b;Stats total;int id=0,bad=0,used=0;while(getline(f,a)){assert(getline(d,b));int i=id++;if(i<start||i>=end||(!selected.empty()&&!selected.count(i)))continue;istringstream x(a),z(b);string h;x>>h;assert(h=="Y");array<int,12> y;for(int&v:y)x>>v;int j,S,n;z>>j>>S>>n;assert(j==i);for(int k=0,w;k<n;k++)z>>w;z>>n;vector<int>D;for(int k=0,v,m;k<n;k++){z>>v>>m;assert(v>0&&v<625&&m>0);D.push_back(v);}assert(z);int dir=1,best=126;for(int l=1;l<625;l++)if(norm(l)==l){set<int> u;for(int v:D)u.insert(project(v,l)%125);if((int)u.size()<best){best=u.size();dir=l;}}if(best>group_limit){cout<<i<<" SKIP "<<best<<endl;continue;}Search c;c.id=i;c.S=dec(project(S,dir));for(int&v:y)v=project(v,dir);c.eq=moments(y);map<int,set<int>> G;for(int v:D){int w=project(v,dir);G[w%125].insert(w/125);}for(auto&[u,l]:G){Group g;g.u=dec(u);g.lifts.assign(l.begin(),l.end());g.prepare();c.g.push_back(move(g));}c.run();total.merge(c.st);used++;bad+=c.found;cout<<i<<" "<<D.size()<<" "<<dir<<" "<<best<<" "<<c.eq.size()<<" ";print(c.st,cout);cout<<" "<<c.found<<endl;}
 assert(!getline(d,b)&&id==522);cerr<<"CASES "<<used<<" SURVIVORS "<<bad<<" TOTAL ";print(total,cerr);cerr<<"\n";return bad?1:0;}
