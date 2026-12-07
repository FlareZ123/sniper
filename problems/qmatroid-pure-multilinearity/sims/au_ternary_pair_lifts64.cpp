#define AU64_SCALAR_LIBRARY
#include "au_ternary_scalar_lifts64.cpp"
// Use all exact normalized single-map catalogs to enumerate local pairs at a top line.
using Map=array<int,6>;
struct Form {int L,M,r; vector<int> W; array<int,K> label; int size; int orbit=-1,scale=0;};
struct Catalog {vector<Map> nonscalar;};
vector<vector<int>> WC;
map<vector<int>,int> wi;
vector<Catalog> catalogs;
vector<int> zs;
vector<int> uniq(vector<int> a){sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());return a;}
void prep(string dir){WC=orbit4();for(int i=0;i<(int)WC.size();i++)wi[WC[i]]=i;catalogs.resize(WC.size());for(int i=0;i<(int)WC.size();i++){ifstream f(dir+"/scalar-lift-orbit-"+to_string(i)+".txt");assert(f);set<Map>s;Map a;while(f>>a[0]){for(int j=1;j<6;j++)assert(f>>a[j]);for(int j=5;j>=0;j--)a[j]=sub(a[j],mul(a[0],pw[j]));assert(a[0]==0);s.insert(a);}catalogs[i].nonscalar.assign(s.begin(),s.end());cout<<"catalog "<<i<<" shapes="<<s.size()<<endl;assert(!s.empty());}
 for(int z=1;z<K;z++){int i=z;while(i%3==0)i/=3;if(i%3==1)zs.push_back(z);}assert(zs.size()==364);}
Form makeForm(const BP&bp,const vector<int>& P,const vector<int>& SX){int p=eval(bp.x,P),p2=eval(bp.y,P),r=mul(p2,iv[p]);Form a;a.r=r;a.L=sub(bp.y[1],mul(r,bp.x[1]));a.M=sub(bp.y[2],mul(r,bp.x[2]));for(int x:SX)for(int y:SX)a.W.push_back(add(x,mul(r,y)));a.W=uniq(a.W);a.label.fill(-1);vector<int>cos{0};for(int w:a.W)a.label[w]=0;for(int j=0;j<6;j++){int t=pw[j];if(a.label[t]>=0)continue;int n=cos.size();for(int d=1;d<3;d++)for(int i=0;i<n;i++){int y=add(cos[i],mul(d,t)),id=cos.size();cos.push_back(y);for(int w:a.W){assert(a.label[add(w,y)]<0);a.label[add(w,y)]=id;}}}a.size=cos.size();assert(a.size*a.W.size()==K);if(a.W.size()==81){vector<int>c=canonN(a.W);a.orbit=wi.at(c);for(int z:a.W)if(z){vector<int>v;for(int y:c)v.push_back(mul(z,y));sort(v.begin(),v.end());if(v==a.W){a.scale=z;break;}}assert(a.scale);}return a;}
int evalMap(Map a,int z){int r=0;for(int i=0;i<6;i++)r=add(r,mul(z/pw[i]%3,a[i]));return r;}
struct Result {Map A,B;};
struct Local {vector<Result> out;vector<V> gauge;uint64_t shapes=0,shapeGood=0;int x=0,selected1=-1,selected2=-1,ns=0;};
vector<Map> scaledCatalog(Form a){assert(a.orbit>=0);vector<Map>out=catalogs[a.orbit].nonscalar;for(Map&m:out)for(int&x:m)x=mul(a.scale,x);return out;}
vector<array<int,364>> slope(const vector<Map>&a){vector<array<int,364>>out(a.size());for(int i=0;i<(int)a.size();i++)for(int z=0;z<364;z++)out[i][z]=mul(iv[zs[z]],evalMap(a[i],zs[z]));return out;}
using Mask=__uint128_t;
struct Constraint{int p,q,alpha,beta,size;vector<array<uint8_t,364>> a,b;vector<int> offs;};
Local local(const vector<int>&P,const vector<int>&SX){Local ret;vector<Form>F;for(auto bp:bottomPlanes())F.push_back(makeForm(bp,P,SX));uint64_t best=-1;int i1=-1,i2=-1;for(int i=0;i<13;i++)if(F[i].orbit>=0)for(int j=i+1;j<13;j++)if(F[j].orbit>=0){int dt=sub(mul(F[i].L,F[j].M),mul(F[i].M,F[j].L));if(!dt)continue;uint64_t sz=uint64_t(catalogs[F[i].orbit].nonscalar.size())*catalogs[F[j].orbit].nonscalar.size();if(sz<best){best=sz;i1=i;i2=j;}}
 if(i1<0)return ret;ret.selected1=i1;ret.selected2=i2;
 int L1=F[i1].L,M1=F[i1].M,L2=F[i2].L,M2=F[i2].M,d=iv[sub(mul(L1,M2),mul(M1,L2))];
 auto A=scaledCatalog(F[i1]),B=scaledCatalog(F[i2]);auto As=slope(A),Bs=slope(B);ret.shapes=uint64_t(A.size())*B.size();
 // Enumerate one representative for each scalar gauge coset, after changing basis to H1,H2.
 vector<V>g;for(int s:SX)for(int t:SX)for(int w:SX){V x={sub(t,mul(P[1],s)),sub(w,mul(P[2],s))};ret.gauge.push_back(x);g.push_back({add(mul(L1,x[0]),mul(M1,x[1])),add(mul(L2,x[0]),mul(M2,x[1]))});}
 set<int>gs;for(V x:g)gs.insert(enc(x));assert(gs.size()==729);
 vector<bool>seen(K2);vector<V>off;for(int i=0;i<K2;i++)if(!seen[i]){V a=dec(i);off.push_back(a);for(V x:g){int j=enc(vadd(a,x));assert(!seen[j]);seen[j]=true;}}assert(off.size()==729);
 vector<Constraint>C;for(int k=0;k<13;k++){Form& f=F[k];Constraint c;c.size=f.size;c.p=k;c.alpha=mul(d,sub(mul(f.L,M2),mul(f.M,L2)));c.beta=mul(d,sub(mul(f.M,L1),mul(f.L,M1)));assert(c.size<=81);c.a.resize(A.size());c.b.resize(B.size());for(int i=0;i<(int)A.size();i++)for(int z=0;z<364;z++)c.a[i][z]=f.label[mul(ng[c.alpha],As[i][z])];for(int i=0;i<(int)B.size();i++)for(int z=0;z<364;z++)c.b[i][z]=f.label[mul(ng[c.beta],Bs[i][z])];for(V x:off)c.offs.push_back(f.label[add(mul(c.alpha,x[0]),mul(c.beta,x[1]))]);C.push_back(move(c));}
 sort(C.begin(),C.end(),[](const Constraint& a,const Constraint&b){if(a.size!=b.size)return a.size<b.size;return bool(a.alpha&&a.beta)>bool(b.alpha&&b.beta);});
 vector<Mask>allowed(13);for(int i=0;i<(int)A.size();i++)for(int j=0;j<(int)B.size();j++){
 bool ok=true;for(int k=0;k<13;k++){auto&c=C[k];Mask m=(Mask(1)<<c.size)-1;for(int z=0;z<364;z++){m &= ~(Mask(1)<<ad[c.a[i][z]][c.b[j][z]]);if(!m){ok=false;break;}}if(!ok)break;allowed[k]=m;}if(!ok)continue;ret.shapeGood++;
 for(int k=0;k<729;k++){ok=true;for(int p=0;p<13;p++)if(!(allowed[p]&(Mask(1)<<C[p].offs[k]))){ok=false;break;}if(!ok)continue;Map H1=A[i],H2=B[j];for(int t=0;t<6;t++){H1[t]=add(H1[t],mul(off[k][0],pw[t]));H2[t]=add(H2[t],mul(off[k][1],pw[t]));}Result R;for(int t=0;t<6;t++){R.A[t]=mul(d,sub(mul(M2,H1[t]),mul(M1,H2[t])));R.B[t]=mul(d,sub(mul(L1,H2[t]),mul(L2,H1[t])));}ret.out.push_back(R);if(A[i]!=Map{}||B[j]!=Map{})ret.ns++;}}
 return ret;}
int main(int argc,char**argv){init();string dir=argc>1?argv[1]:".";prep(dir);auto T=orbit3();int first=argc>2?atoi(argv[2]):0,last=argc>3?atoi(argv[3]):T.size();int fail=0,sc=0,ns=0,unknown=0;uint64_t totalShapes=0,totalGood=0,totalOut=0,totalNs=0;for(int i=first;i<last;i++){auto b=basis1(T[i]),p=basis1(dual(T[i]));auto S=topS(b[1],b[2]);vector<Local> res;for(V x:{V{1,0},V{0,1}}){vector<int>sx;for(V y:S)sx.push_back(det(x,y));sx=uniq(sx);assert(sx.size()==9);res.push_back(local(p,sx));}cout<<"orbit "<<i<<" T="<<b[1]<<","<<b[2]<<" P="<<p[1]<<","<<p[2];for(auto& R:res){cout<<" selected="<<R.selected1<<","<<R.selected2<<" shapes="<<R.shapes<<" shapeGood="<<R.shapeGood<<" lifts="<<R.out.size()<<" nonscalar="<<R.ns;totalShapes+=R.shapes;totalGood+=R.shapeGood;totalOut+=R.out.size();totalNs+=R.ns;}cout<<endl;
 if(res[0].selected1<0||res[1].selected1<0)unknown++;else if(res[0].out.empty()||res[1].out.empty())fail++;else if(!res[0].ns&&!res[1].ns)sc++;else ns++;
 for(int x=0;x<2;x++)if(res[x].selected1>=0){ofstream f(dir+"/pair-orbit-"+to_string(i)+"-"+to_string(x)+".txt");for(auto r:res[x].out){for(int v:r.A)f<<v<<" ";for(int v:r.B)f<<v<<" ";f<<"\n";}}}
 cout<<"TOTAL fail="<<fail<<" scalar="<<sc<<" nonscalar="<<ns<<" unknown="<<unknown<<" shapes="<<totalShapes<<" good="<<totalGood<<" local="<<totalOut<<" nonscalarLocal="<<totalNs<<endl;}
