// Exact extension of quartic_six_cover.cpp to every pair of complete
// degree-six series on the 31 smooth pointless plane quartics over F5.
// Compile beside the pinned prior source (blob 33328217eb97748e07e08fda76607cdadce62549).
#define main prior_quartic_six_main
#include "quartic_six_cover.cpp"
#undef main
#include <iomanip>
#include <limits>

Mat pencil_image(const Mat& cols,const Mat& u,int d){
 Mat a;
 for(auto& x:u)for(int j=0;j<4;j++){
  Vec v(d);for(int k=0;k<4;k++)if(x[k])for(int l=0;l<d;l++)v[l]=(v[l]+x[k]*cols[4*k+j][l])%5;
  a.push_back(v);
 }
 return a;
}
struct Products{
 Mat rel;Vec piv;
 explicit Products(const Vec&f){for(int i=0;i<6;i++){Vec v(6);v[i]=1;rel.push_back(mulpol(f,4,v,2));}assert(rref(rel,28,&piv)==6);}
 Mat operator()(const Mat&a,const Mat&b)const{
  Mat cols;for(auto& x:a)for(auto& y:b){auto v=mulpol(x,3,y,3);for(int i=0;i<6;i++){int c=v[piv[i]];for(int j=0;j<28;j++)v[j]=mod(v[j]-c*rel[i][j]);}cols.push_back(v);}return cols;
 }
};
struct AllCover{
 static constexpr int N=3125, Mask=4095;
 vector<uint32_t> all,live;
 vector<Mat> us=pencils();
 uint8_t add25[25][25]{};
 uint8_t low[N],high[N];
 AllCover(){
  for(int a=0;a<25;a++)for(int b=0;b<25;b++)add25[a][b]=(a%5+b%5)%5+5*((a/5+b/5)%5);
  int P[11];P[0]=1;for(int k=1;k<=10;k++)P[k]=5*P[k-1];
  // The first nonzero coordinate in this little-endian code is normalized.
  for(int k=0;k<10;k++)for(int t=0;t<P[9-k];t++){int n=P[k]*(1+5*t);all.push_back((n%N)|((n/N)<<12));}
  assert(all.size()==2441406);
  mt19937 rng(201207);shuffle(us.begin(),us.end(),rng);
 }
 void table(uint8_t* a,const Mat& h,int off,int sign){
  a[0]=0;int len=1;
  for(int k=0;k<5;k++){
   int x=mod(sign*h[0][off+k]),y=mod(sign*h[1][off+k]);
   for(int j=1;j<5;j++){
    int v=(j*x)%5+5*((j*y)%5);
    for(int t=0;t<len;t++)a[j*len+t]=add25[a[t]][v];
   }
   len*=5;
  }
  assert(len==N);
 }
 pair<int,size_t> run(const Mat& cols,int d){
  // Independent full-pencil rank check, even for cases later skipped by coverage.
  assert(d==9||d==10);
  if(d==9){for(auto&u:us)assert(matrank(pencil_image(cols,u,d),d)==8);return {0,numeric_limits<size_t>::max()};}
  live=all;int visits=0;
  for(auto&u:us){
   auto h=nullspace(pencil_image(cols,u,10),10);assert(h.size()==2);
   table(low,h,0,1);table(high,h,5,-1);
   size_t n=0;for(uint32_t x:live){live[n]=x;n+=(low[x&Mask]!=high[x>>12]);}live.resize(n);visits++;
   if(live.empty())break;
  }
  return {visits,live.size()};
 }
};
struct Series{Mat basis;vector<Mat> through;bool special;};
int main(int argc,char**argv){
 int only=argc>1?atoi(argv[1]):0;int cover=argc>2?atoi(argv[2]):1;
 assert(only>=0&&only<=31);assert(cover==0||cover==1||cover==2);
 Field k2(2,{2,0}),k3(3,{1,0,1});AllCover c;
 long long total=0,compatible=0,old=0,newcount=0,covered=0,holes=0,visits=0,dim9=0,dimlow=0;
 for(int ci=0;ci<31;ci++){
  if(only&&only!=ci+1)continue;
  Vec f(curves[ci].begin(),curves[ci].end());Products products(f);
  auto S=getplaces(k2,f),T=getplaces(k3,f);assert(!T.empty());
  for(int a=0;a<5;a++)for(int b=0;b<5;b++)assert(k2.eval({1,a,b},exps(4),f));for(int a=0;a<5;a++)assert(k2.eval({0,1,a},exps(4),f));assert(k2.eval({0,0,1},exps(4),f));
  vector<Series> L;int ns=0;
  for(size_t t=0;t<T.size();t++){
   Series s;s.basis=nullspace(join(T[0].c3,t?T[t].c3:T[0].j3),10);assert(s.basis.size()==4);
   int cr=matrank(join(T[0].c2,t?T[t].c2:T[0].j2),6);assert(cr>=5);s.special=cr<6;ns+=s.special;
   for(auto&p:S){auto u=nullspace(restrict_rows(p.c3,s.basis),4);assert(u.size()==2||u.size()==3);u.resize(2);s.through.push_back(u);}
   L.push_back(s);
  }
  assert(ns==(int)S.size());
  int co=0,oc=0,nc=0,cv=0,hh=0,n9=0,nlow=0,vs=0;
  vector<int> deg(T.size());
  for(size_t i=0;i<T.size();i++)for(size_t j=i+1;j<T.size();j++){
   total++;
   auto cols=products(L[i].basis,L[j].basis);
   auto basis=cols;Vec piv;int d=rref(basis,28,&piv);assert(d<=10);
   for(auto&v:cols){Vec x;for(int p:piv)x.push_back(v[p]);v=x;}
   bool bad=false;for(auto&u:L[i].through)if(matrank(pencil_image(cols,u,d),d)<8){bad=true;break;}
   if(bad)continue;
   // A check in the opposite factor, with no geometry assumed by the code.
   Mat tr;for(int y=0;y<4;y++)for(int x=0;x<4;x++)tr.push_back(cols[4*x+y]);
   for(auto&u:L[j].through)assert(matrank(pencil_image(tr,u,d),d)==8);
   co++;deg[i]++;deg[j]++;assert(!(L[i].special&&L[j].special));
   bool prior=L[i].special||L[j].special;
   if(prior)oc++;else nc++;
   if(d<9){nlow++;continue;} // field full-product-span theorem excludes these
   if(d==9){n9++;cout<<"DIM9 "<<ci+1<<" "<<i<<" "<<j<<" prior="<<prior<<endl;}
   if(!cover||(cover==1&&prior))continue;
   auto [v,h]=c.run(cols,d);vs+=v;
   cout<<"case "<<ci+1<<" "<<i<<" "<<j<<" prior="<<prior<<" dim="<<d<<" visits="<<v<<" holes="<<h<<endl;
   if(!h)cv++;else {hh++;if(d==10){cout<<"uncovered";for(auto z:c.live)cout<<" "<<z;cout<<endl;}}
  }
  for(int x:deg)assert(x==deg[0]); // translation invariance in Pic^6
  compatible+=co;old+=oc;newcount+=nc;covered+=cv;holes+=hh;visits+=vs;dim9+=n9;dimlow+=nlow;
  cout<<"MODEL "<<ci+1<<" S="<<S.size()<<" T="<<T.size()<<" pairs="<<T.size()*(T.size()-1)/2<<" compatible="<<co<<" prior="<<oc<<" new="<<nc<<" degree="<<deg[0]<<" covered="<<cv<<" residual="<<hh<<" dim9="<<n9<<" dimlow="<<nlow<<" visits="<<vs<<endl;
 }
 cout<<"TOTAL pairs="<<total<<" compatible="<<compatible<<" prior="<<old<<" new="<<newcount<<" covered="<<covered<<" residual="<<holes<<" dim9="<<dim9<<" dimlow="<<dimlow<<" visits="<<visits<<endl;
}
