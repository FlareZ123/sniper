#define main gabidulin_local_main
#include "gabidulin_interpolation45.cpp"
#undef main
// Exact enumeration of a 3-monomial core plus a 1- or 2-term linearized polynomial.
// Output Frobenius rotates exponents. Input Frobenius followed by inverse output
// Frobenius fixes exponent support and acts on coefficient ratios by squaring.
using V4=array<U,4>; using V3=array<U,3>;
struct Pattern{int core,extra;int lambda;};
vector<Pattern> patterns;
vector<int> on[256];
int det3[256][11811]; // Indexed by a 3-element mask (all columns increasing).
int determinant(V3 a,V3 b,V3 c){return mt[a[0]][mt[b[1]][c[2]]^mt[b[2]][c[1]]]^mt[a[1]][mt[b[0]][c[2]]^mt[b[2]][c[0]]]^mt[a[2]][mt[b[0]][c[1]]^mt[b[1]][c[0]]];}
int dot(V3 a,V3 b){return mt[a[0]][b[0]]^mt[a[1]][b[1]]^mt[a[2]][b[2]];}
V3 normal(V3 a,V3 b){return {U(mt[a[1]][b[2]]^mt[a[2]][b[1]]),U(mt[a[0]][b[2]]^mt[a[2]][b[0]]),U(mt[a[0]][b[1]]^mt[a[1]][b[0]])};}
int rot(int m){return (m>>1)|((m&1)<<7);}
int index3(int m){assert(__builtin_popcount(m)==3);return m;}
void prepare(){for(int k=0;k<(int)bases.size();k++){auto A=bases[k];for(int s=1;s<8;s++){int x=0;for(int j=0;j<3;j++)if(s>>j&1)x^=A[j];on[x].push_back(k);}}
 for(int x=1;x<256;x++)assert(on[x].size()==(trace(x)?0:651));
 for(int m=0;m<256;m++)if(__builtin_popcount(m)==3){int a=__builtin_ctz(m),b=__builtin_ctz(m^(1<<a)),c=__builtin_ctz(m^(1<<a)^(1<<b));for(int k=0;k<(int)bases.size();k++){auto A=bases[k];det3[m][k]=determinant({pw[A[0]][a],pw[A[0]][b],pw[A[0]][c]},{pw[A[1]][a],pw[A[1]][b],pw[A[1]][c]},{pw[A[2]][a],pw[A[2]][b],pw[A[2]][c]});}}
 // Single-term cases: ten masks up to rotation, split off the last exponent.
 int mcount=0,mtotal=0;for(int m=0;m<256;m++)if(__builtin_popcount(m)==4){int k=m,len=0,mn=m;do{mn=min(mn,k);len++;k=rot(k);}while(k!=m);if(m!=mn)continue;int ex=1<<(31-__builtin_clz(m));patterns.push_back({m^ex,ex,0});mcount++;mtotal+=len;}assert(mcount==10&&mtotal==70);
 // Two-term cases: patterns (disjoint 3-set,2-set) modulo simultaneous rotation.
 // No stabilizer is possible since the 3-set has odd size. 560/8=70 classes.
 // Coefficient ratio lambda in GF(256)^*, modulo Frobenius (35 orbits).
 vector<int> coeff;bool seen[256]={};int total=0;for(int a=1;a<256;a++)if(!seen[a]){coeff.push_back(a);int b=a;do{seen[b]=1;total++;b=sq[b];}while(b!=a);}assert(total==255&&coeff.size()==35);
 int paircount=0;for(int c=0;c<256;c++)if(__builtin_popcount(c)==3)for(int e=0;e<256;e++)if(__builtin_popcount(e)==2&&!(c&e)){pair<int,int>p{c,e},q=p;int len=0;do{if(q<p)break;len++;q={rot(q.first),rot(q.second)};}while(q!=p);if(len<8)continue;paircount++;for(int a:coeff)patterns.push_back({c,e,a});}assert(paircount==70&&patterns.size()==2460);
}
struct Ambient {
 Pattern p; vector<int> core,extra;vector<V4> kernels;vector<int> defects;vector<bool> repeated;array<V4,256> eval{};
 Ambient(Pattern pat):p(pat){for(int i=0;i<8;i++){if(p.core>>i&1)core.push_back(i);if(p.extra>>i&1)extra.push_back(i);}assert(core.size()==3&&(extra.size()==1||extra.size()==2));for(int x=0;x<256;x++){for(int j=0;j<3;j++)eval[x][j]=pw[x][core[j]];eval[x][3]=pw[x][extra[0]]^(extra.size()==2?mt[p.lambda][pw[x][extra[1]]]:0);}
  vector<pair<V4,int>> list;for(int k=0;k<(int)bases.size();k++){V4 v{};v[3]=det3[p.core][k];for(int i=0;i<3;i++){int c=p.core^(1<<core[i]);v[i]=det3[c|(1<<extra[0])][k]^(extra.size()==2?mt[p.lambda][det3[c|(1<<extra[1])][k]]:0);} // all determinant signs coincide in characteristic two.
   auto it=find_if(v.begin(),v.end(),[](U x){return x!=0;});if(it==v.end())defects.push_back(k);else{U z=iv[*it];for(U &t:v)t=mt[z][t];for(int x:bases[k]){int s=0;for(int j=0;j<4;j++)s^=mt[eval[x][j]][v[j]];assert(!s);}list.push_back({v,k});}kernels.push_back(v);
  }
  repeated.resize(kernels.size());sort(list.begin(),list.end());for(int i=1;i<(int)list.size();i++)if(list[i].first==list[i-1].first)repeated[list[i].second]=repeated[list[i-1].second]=true;
 }
 V3 project(V4 a,V4 b,int omit){V3 v{};int p=0;for(int j=0;j<4;j++)if(j!=omit)v[p++]=b[j]^mt[b[omit]][a[j]];return v;}
 V3 evaluation(int x,int omit){V3 r{};int p=0;for(int j=0;j<4;j++)if(j!=omit)r[p++]=eval[x][j];return r;}
};
// Subline test: every GF(16)-subline through distinct points a,b maps to
// GF(16)^* times one scalar, together with 0,infinity, after a->infty,b->0.
int det2(int x,int y){if(x==256||y==256)return x==y?0:1;return x^y;}
int pow15[256];
bool subline(const vector<int>& A){if(A.size()<17)return false;int n=A.size(),limit=n-15; // select n-15+1 points, guaranteeing at least two of any 17-point subline; n-15 is already sufficient since at most n-17 outside.
 for(int i=0;i<limit;i++)for(int j=i+1;j<limit;j++){int count[256]={};int a=A[i],b=A[j];for(int t:A)if(t!=a&&t!=b){int z=mt[det2(t,b)][iv[det2(t,a)]];assert(z);if(++count[pow15[z]]==15)return true;}}return false;}
struct Local{V3 r;int piv;vector<int>A;};
V3 lift(const Local &l,int t){V3 b{};int i=(l.piv+1)%3,j=(l.piv+2)%3;b[i]=t==256?0:1;b[j]=t==256?1:t;b[l.piv]=mt[iv[l.r[l.piv]]][mt[b[i]][l.r[i]]^mt[b[j]][l.r[j]]];assert(!dot(b,l.r));return b;}
struct Stats{int repeat=0,local=0,fallback=0,surv=0;uint64_t tests=0;int max_second=0;};
void verifyX(Ambient&a,int X,Stats&st,bool interp){if(a.repeated[X]){st.repeat++;return;}V4 ex=a.kernels[X];int omit=find_if(ex.begin(),ex.end(),[](U v){return v!=0;})-ex.begin();assert(omit<4&&ex[omit]==1);
 vector<Local> loc;for(int y=1;y<8;y++){int x=0;for(int i=0;i<3;i++)if(y>>i&1)x^=bases[X][i];V3 r=a.evaluation(x,omit);int piv=find_if(r.begin(),r.end(),[](U v){return v!=0;})-r.begin();assert(piv<3);int i=(piv+1)%3,j=(piv+2)%3;bitset<257>s;
  // Every forbidden line in the evaluation plane is represented by some
  // U containing x: choose a 3-space through x inside its word's kernel.
  for(int k:on[x])if(k!=X){auto b=a.project(ex,a.kernels[k],omit);assert(!dot(b,r)&&(b[i]||b[j]));s.set(b[i]?mt[b[j]][iv[b[i]]]:256);}vector<int>A;for(int t=0;t<=256;t++)if(!s[t])A.push_back(t);loc.push_back({r,piv,move(A)});
 }
 sort(loc.begin(),loc.end(),[](auto&a,auto&b){return a.A.size()<b.A.size();});vector<int> good;for(int i=0;i<7&&good.size()<2;i++){if(loc[i].A.size()>32)break;if(!subline(loc[i].A))good.push_back(i);}
 if(good.size()<2){st.fallback++;if(!interp){cout<<"fallback X "<<X<<" sizes";for(auto&l:loc)cout<<" "<<l.A.size();cout<<"\n";return;}auto save=polys;polys.clear();polys.push_back({0,0,0});for(int k=0;k<(int)a.kernels.size();k++)if(k!=X)polys.push_back(a.project(ex,a.kernels[k],omit));int s=solve(0);polys=move(save);if(s){st.surv++;cout<<"interpolation survivor X "<<X<<"\n";}return;}
 st.local++;auto &l=loc[good[0]],&m=loc[good[1]];st.max_second=max(st.max_second,(int)m.A.size());
 for(int t:l.A)for(int u:m.A){st.tests++;auto n=normal(lift(l,t),lift(m,u));assert(n[0]||n[1]||n[2]); // distinct lines, since shared intersection is forbidden
  // Test in original coordinates, lifting normal to linear functional vanishing on ex.
  V4 N{};int j=0;for(int i=0;i<4;i++)if(i!=omit){N[i]=n[j++];N[omit]^=mt[N[i]][ex[i]];}
  bool ok=true;for(int k=0;k<(int)a.kernels.size();k++)if(k!=X){auto b=a.kernels[k];if(!(mt[N[0]][b[0]]^mt[N[1]][b[1]]^mt[N[2]][b[2]]^mt[N[3]][b[3]])){ok=false;break;}}
  if(ok){st.surv++;cout<<"field plane survivor X "<<X<<"\n";}
 }
}

// Rank-two exceptional evaluation. Compute the K^2 exceptional shortening.
pair<V4,V4> exceptional_basis(const Ambient&a,int X){array<V4,3> M{};for(int i=0;i<3;i++)M[i]=a.eval[bases[X][i]];int r=0;vector<int> piv,free;for(int j=0;j<4;j++){int k=r;while(k<3&&!M[k][j])k++;if(k==3){free.push_back(j);continue;}swap(M[r],M[k]);int z=iv[M[r][j]];for(auto&v:M[r])v=mt[v][z];for(int i=0;i<3;i++)if(i!=r&&M[i][j]){int z=M[i][j];for(int l=0;l<4;l++)M[i][l]^=mt[z][M[r][l]];}piv.push_back(j);r++;}assert(r==2&&free.size()==2);auto vec=[&](int f){V4 v{};v[f]=1;for(int i=0;i<2;i++)v[piv[i]]=M[i][f];for(int x:bases[X]){int z=0;for(int j=0;j<4;j++)z^=mt[v[j]][a.eval[x][j]];assert(!z);}return v;};return{vec(free[0]),vec(free[1])};}
void verify_single(Ambient&a,int X,Stats&st){auto [f,g]=exceptional_basis(a,X);set<V4> used;for(int k=0;k<(int)a.kernels.size();k++)if(k!=X)used.insert(a.kernels[k]);int tested=0,skip=0;
 for(int t=0;t<=256;t++){V4 ex{};for(int j=0;j<4;j++)ex[j]=t==256?g[j]:f[j]^mt[t][g[j]];int omit=find_if(ex.begin(),ex.end(),[](U v){return v!=0;})-ex.begin();assert(omit<4);int z=iv[ex[omit]];for(auto&v:ex)v=mt[z][v];if(used.count(ex)){skip++;continue;}tested++;
  vector<Local> loc;for(int y=1;y<8;y++){int x=0;for(int i=0;i<3;i++)if(y>>i&1)x^=bases[X][i];V3 r=a.evaluation(x,omit);int piv=find_if(r.begin(),r.end(),[](U v){return v!=0;})-r.begin();assert(piv<3);int i=(piv+1)%3,j=(piv+2)%3;bitset<257>s;for(int k:on[x])if(k!=X){auto b=a.project(ex,a.kernels[k],omit);assert(!dot(b,r)&&(b[i]||b[j]));s.set(b[i]?mt[b[j]][iv[b[i]]]:256);}vector<int>A;for(int t=0;t<=256;t++)if(!s[t])A.push_back(t);loc.push_back({r,piv,move(A)});}
  sort(loc.begin(),loc.end(),[](auto&a,auto&b){return a.A.size()<b.A.size();});auto&l=loc[0];auto&m=loc[1];st.max_second=max(st.max_second,(int)m.A.size());
  for(int t:l.A)for(int u:m.A){st.tests++;auto n=normal(lift(l,t),lift(m,u));assert(n[0]||n[1]||n[2]);V4 N{};int j=0;for(int i=0;i<4;i++)if(i!=omit){N[i]=n[j++];N[omit]^=mt[N[i]][ex[i]];}bool ok=true;for(int k=0;k<(int)a.kernels.size();k++)if(k!=X){auto b=a.kernels[k];if(!(mt[N[0]][b[0]]^mt[N[1]][b[1]]^mt[N[2]][b[2]]^mt[N[3]][b[3]])){ok=false;break;}}if(ok){st.surv++;cout<<"single defect field survivor X "<<X<<"\n";}}
 }
 assert(tested+skip==257);cout<<"single X "<<X<<" skipped "<<skip<<" tested "<<tested<<" planes "<<st.tests<<" max_second "<<st.max_second<<" survivors "<<st.surv<<"\n";
}
int main(int argc,char**argv){init();enumerate();auto reps=exceptional();prepare();for(int a=1;a<256;a++){int b=1;for(int i=0;i<15;i++)b=mt[b][a];pow15[a]=b;}bool interp=argc>3&&string(argv[3])=="interp";if(interp)orbits();int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):patterns.size();assert(0<=start&&start<=end&&end<=(int)patterns.size());for(int i=start;i<end;i++){auto p=patterns[i];Ambient a(p);cout<<"pattern "<<i<<" core "<<p.core<<" extra "<<p.extra<<" lambda "<<p.lambda<<" defects "<<a.defects.size()<<flush;if(a.defects.size()>=2){cout<<" ruled out\n";continue;}if(a.defects.size()==1){cout<<" SINGLE DEFECT\n";{Stats st;verify_single(a,a.defects[0],st);assert(!st.surv);}continue;}cout<<"\n";if(argc>4&&string(argv[4])=="single")continue;Stats st;for(int X:reps)verifyX(a,X,st,interp);cout<<"pattern "<<i<<" repeated "<<st.repeat<<" local "<<st.local<<" fallback "<<st.fallback<<" tests "<<st.tests<<" max_second "<<st.max_second<<" survivors "<<st.surv<<"\n"<<flush;assert(!st.surv&&(!st.fallback||interp));}}
