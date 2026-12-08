/* Ternary primitive rational degree budgets, with exact finite specializations.
   g++ -O3 -march=native -std=c++17 -fopenmp rank8_budget12.cpp -o rank8_budget12
   ./rank8_budget12 b c d [lo] [hi], 2<=b<=c<=5, 2<=d<=5, 1+b+c+d<=14.
   Choose unordered B,C when b=c; otherwise labeled degree-distinct B,C.
   Base-change test only on full triple-rank-eight positives.
*/
#define main rank8_basechange_unused_main
#include "rank8_basechange.cpp"
#undef main
vector<Orb> orbits2(int b,int c){auto v=pencils(b),w=pencils(c);set<array<Pair,2>> seen;vector<Orb> out;int num=0;Pair A={1,2};for(int i=0;i<(int)v.size();i++)for(int j=b==c?i+1:0;j<(int)w.size();j++){array<Pair,2> p={v[i],w[j]};if(seen.count(p))continue;set<array<Pair,2>> o;for(auto m:group){array<Pair,2> s={transf(p[0],m,b),transf(p[1],m,c)};if(b==c)sort(s.begin(),s.end());o.insert(s);}for(auto s:o)assert(seen.insert(s).second);if(productmap({A,p[0],p[1]}).rank==8){out.push_back({p[0],p[1],(int)o.size()});num+=o.size();}}assert(seen.size()==(b==c?v.size()*(v.size()-1)/2:v.size()*w.size()));cerr<<"B,C pair orbits rank8="<<out.size()<<" weighted="<<num<<" all="<<seen.size()<<"\n";return out;}
pair<W,W> reduce(const Map&m,W v){W t=0;for(int k=15;k>=0;k--)if(m.p[k]&&at(v,k)){int a=at(v,k);v=sub(v,sc(m.p[k],a));t=add(t,sc(m.lift[k],a));}return {v,t};}
vector<W> specialize(const Map&m,W f,int d){Map m2;vector<W> l;for(int i=0;i<=d-11;i++){auto [v,t]=reduce(m,shift(f,i));size_t n=m2.ker.size();m2.insert(v,mon(i));l.push_back(t);if(m2.ker.size()>n){W x=m2.ker.back(),z=0;for(int j=0;j<=i;j++)z=add(z,sc(l[j],at(x,j)));assert(z);}}vector<W> out;for(W x:m2.ker){W z=0;for(int j=0;j<(int)l.size();j++)z=add(z,sc(l[j],at(x,j)));assert(z);out.push_back(z);}return out;}
bool addgood(vector<W>&S,W x){int sz=S.size();for(W z:S)if(realtab[code(add(z,x))])return false;S.resize(3*sz);for(int j=0;j<sz;j++)S[sz+j]=add(S[j],x),S[2*sz+j]=sub(S[j],x);return true;}
int main(int argc,char**argv){setup();realsetup();assert(argc>=4);int b=atoi(argv[1]),c=atoi(argv[2]),d=atoi(argv[3]),D=1+b+c+d;assert(D>=11&&D<=15);auto o=orbits2(b,c);auto dd=pencils(d);vector<int> fs;for(int f=0;f<P(11);f++)if(irr(pack(f)))fs.push_back(f);assert(fs.size()==(P(11)-3)/11);cerr<<"irreducibles="<<fs.size()<<"\n";int lo=argc>4?atoi(argv[4]):0,hi=argc>5?atoi(argv[5]):o.size();assert(0<=lo&&lo<=hi&&hi<=(int)o.size());atomic<U> fam(0),goodfam(0),positives(0),total(0),extwin(0),max9(0);double st=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1)
 for(int k=lo;k<hi;k++){auto [B,C,w]=o[k];int nf=0,np=0,ne=0;for(Pair H:dd){if(H==B||H==C)continue;fam++;auto m=productmap({{1,2},B,C,H});if(!good(m))continue;
 if(productmap({{1,2},B,H}).rank!=8||productmap({{1,2},C,H}).rank!=8||productmap({B,C,H}).rank!=8)continue;
 goodfam++;nf++;auto ks=span(m.ker);for(int f0:fs){W f=mon(11)|pack(f0);auto ext=specialize(m,f,D);assert(m.ker.size()+ext.size()>=5);vector<W>S=ks;bool ok=true;for(W x:ext)if(!addgood(S,x)){ok=false;break;}if(!ok)continue;positives++;np++;vector<W>K=m.ker;K.insert(K.end(),ext.begin(),ext.end());auto z=change9(K);uint64_t t=max9.load();while(t<(U)z.count&&!max9.compare_exchange_weak(t,z.count)){}if(z.good)extwin++,ne++;
 #pragma omp critical
 {cout<<"WIN "<<k<<" "<<code(B[0])<<" "<<code(B[1])<<" "<<code(C[0])<<" "<<code(C[1])<<" "<<code(H[0])<<" "<<code(H[1])<<" "<<f0<<" dim="<<K.size()<<" base9="<<z.good<<" tested="<<z.count<<" tensor="<<code(z.a)<<","<<code(z.b)<<" matrix=";for(int a:z.mat)cout<<a<<",";cout<<endl;}}
 }
 total++;
 if(nf||k%100==0){
 #pragma omp critical
 {cerr<<"ORBIT "<<k<<" weight="<<w<<" good="<<nf<<" positive="<<np<<" extwin="<<ne<<" done="<<total<<" seconds="<<omp_get_wtime()-st<<"\n";}}}
 cerr<<"DONE pattern="<<b<<","<<c<<","<<d<<" interval="<<lo<<":"<<hi<<" families="<<fam<<" rationalgood_all3="<<goodfam<<" positives="<<positives<<" extwin="<<extwin<<" max9="<<max9<<" seconds="<<omp_get_wtime()-st<<"\n";
}
