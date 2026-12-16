#include "TwoDouble29Core.hpp"
#include "TwoDouble29Domains.hpp"
bool normalize_tuple(array<V,12>const&y,array<int,4> I,array<V,12>&out){
 int a[4][8]{};
 for(int i=0;i<4;i++){for(int j=0;j<4;j++)a[i][j]=y[I[i]][j];a[i][4+i]=1;}
 for(int j=0;j<4;j++){int k=j;while(k<4&&!a[k][j])k++;if(k==4)return false;
 for(int l=0;l<8;l++)swap(a[j][l],a[k][l]);int s=inv[a[j][j]];for(int &x:a[j])x=mod(s*x);
 for(int i=0;i<4;i++)if(i!=j){int s=a[i][j];for(int l=0;l<8;l++)a[i][l]=mod(a[i][l]-s*a[j][l]);}}
 for(int i=0;i<12;i++){V z{};for(int j=0;j<4;j++)for(int k=0;k<4;k++)z[j]+=y[i][k]*a[k][4+j];for(int&x:z)x=mod(x);out[i]=z;}
 return true;
}
array<int,12> canonical3(array<V,12>const&y){
 array<int,12>best;best.fill(625);
 for(int sw=0;sw<2;sw++)for(int fa=0;fa<2;fa++)for(int fb=0;fb<2;fb++)for(int s0=0;s0<2;s0++)for(int s1=0;s1<2;s1++){
 array<V,12>z{};
 for(int i=0;i<4;i++){
 z[i]=y[4*sw+(i^(2*fa))];
 z[4+i]=y[4*(1-sw)+(i^(2*fb))];
 int j=i^(i<2?s0:s1);z[8+i]=y[8+(j^(2*(fa^fb)))];}
 if(z[8]==z[9])continue;
 for(int c:{8,10}){
 if(c==10&&z[10]!=z[11])continue;
 array<V,12>w{};if(!normalize_tuple(z,{0,2,4,c},w))continue;
 if(w[6][3])abort();
 // for case 2 the unequal pair is entirely in W
 if(c==10&&(w[8][3]||w[9][3]))continue;
 array<int,12>r{};for(int i=0;i<12;i++)r[i]=code(w[i]);best=min(best,r);
 }
 }
 return best;
}
bool intersection_possible(V b){
 // W = span A,B, B0=e2, B1=b; u=(b0,b1,0) = -b2 B0+B1.
 int a0=b[0],a1=b[1],b0=mod(-b[2]),b1=1;
 Lin<6>L;
 return L.insert({a0,0,a1,0,0,0,b0})&&
 L.insert({0,a1,a0,0,0,0,b1})&&
 L.insert({0,-b0,0,0,0,-b1,a0-b0-b1})&&
 L.insert({-b1,0,0,0,0,-b0,a1-b0-b1})&&
 L.insert({0,0,0,a0,0,a1,b1})&&
 L.insert({0,0,0,0,a1,a0,b0})&&
 L.insert({0,0,-b1,-b0,0,0,a1-b0-b1})&&
 L.insert({0,0,-b0,0,-b1,0,a0-b0-b1});
}
struct C3 {uint64_t tested=0,partial=0,tensors=0,extension=0,full=0,center=0,canon=0;array<uint64_t,21>ranks{};};
int rank3_census(int mode,int lo,int hi){
 vector<Eq> base,ext;
 for(auto&e:eq){bool known=1,linear=1;for(auto z:e.terms){int k=(z[0]>=10)+(z[1]>=10)+(z[2]>=10);if(k)known=0;if(k>1)linear=0;}if(known)base.push_back(e);else if(linear)ext.push_back(e);}
 array<V,12>y{unit[0],unit[0],unit[1],unit[1],unit[2],unit[2],zero,zero,zero,zero,zero,zero};
 C3 c;int btested=0;
 auto emit=[&](T const&t){
   c.full++;
   Lin<4>L;if(!centered(t,y,L))return;c.center++;
   array<int,12>r{};for(int i=0;i<12;i++)r[i]=code(y[i]);if(canonical3(y)!=r)return;
   L.visit([&](V const&l){c.canon++;cout<<"S ";for(auto v:y)cout<<code(v)<<",";cout<<" T ";for(int a:t)cout<<a;cout<<" L ";for(int a:l)cout<<a;cout<<"\n";});
 };
 for(int b=lo;b<hi;b++){
 if(b<=0||b>=125)continue;
 y[6]=y[7]=vec[b];
 if(!y[6][0]&&!y[6][1])continue;
 if(!legal(y[6],y,6)||!intersection_possible(y[6]))continue;
 btested++;
 if(mode==1){
 y[8]=unit[3];if(!legal(y[8],y,8))abort();
 for(int j=1;j<625;j++){
 y[9]=vec[j];if(y[9]==y[8]||!legal(y[9],y,9))continue;c.tested++;
 Lin<20>L;
 for(auto&e:base){array<int,21>row{};row[20]=e.rhs;for(auto z:e.terms){auto v=co(y[z[0]],y[z[1]],y[z[2]]);for(int k=0;k<20;k++)row[k]+=v[k];}if(!L.insert(row))break;}
 if(!L.ok)continue;c.partial++;c.ranks[L.rank]++;
 L.visit([&](T const&t){c.tensors++;Lin<8>M;
 for(auto&e:ext){array<int,9>row{};row[8]=e.rhs;for(auto z:e.terms){if(z[2]<10)row[8]-=eval(t,y[z[0]],y[z[1]],y[z[2]]);else{int k=4*(z[2]-10);for(int d=0;d<4;d++)row[k+d]+=eval(t,y[z[0]],y[z[1]],unit[d]);}}if(!M.insert(row))break;}
 if(!M.ok)return;
 M.visit([&](array<int,8>const&x){c.extension++;for(int d=0;d<4;d++){y[10][d]=x[d];y[11][d]=x[4+d];}
 if(!legal(y[10],y,10)||!legal(y[11],y,11)||!check(t,y))return;emit(t);
 });
 });
 }
 }else{
 y[10]=y[11]=unit[3];
 for(int i=1;i<125;i++){y[8]=vec[i];if(!legal(y[8],y,8))continue;
 for(int j=i+1;j<125;j++){y[9]=vec[j];if(!legal(y[9],y,9))continue;c.tested++;
 // exact joint linear system for T and linear part, using all top and binary kernel equations
 Lin<24>L;
 for(auto&e:eq){array<int,25>row{};row[24]=e.rhs;for(auto z:e.terms){auto v=co(y[z[0]],y[z[1]],y[z[2]]);for(int k=0;k<20;k++)row[k]+=v[k];}if(!L.insert(row))break;}
 if(!L.ok)continue;c.partial++;
 V mid{};for(auto v:y)mid=add(mid,scale(v,3));
 for(int mask:bmask){V v=mid;for(int k=0;k<12;k++)if(mask>>k&1)v=add(v,scale(y[k],4));array<int,25>row{};auto w=co(v,v,v);copy(w.begin(),w.end(),row.begin());copy(v.begin(),v.end(),row.begin()+20);row[24]=mask==0?1:mask==4095?4:0;if(!L.insert(row))break;}
 if(!L.ok)continue;c.center++;
 array<int,12>r{};for(int k=0;k<12;k++)r[k]=code(y[k]);if(canonical3(y)!=r)continue;
 L.visit([&](array<int,24>const&x){c.canon++;cout<<"S ";for(auto v:y)cout<<code(v)<<",";cout<<" T ";for(int k=0;k<20;k++)cout<<x[k];cout<<" L ";for(int k=20;k<24;k++)cout<<x[k];cout<<"\n";});
 }}
 }
 cerr<<"R3 PROGRESS "<<mode<<" "<<b<<" "<<btested<<" "<<c.tested<<" "<<c.partial<<" "<<c.tensors<<" "<<c.extension<<" "<<c.full<<" "<<c.center<<" "<<c.canon<<"\n";
 }
 cerr<<"R3 FINAL "<<mode<<" "<<btested<<" "<<c.tested<<" "<<c.partial<<" "<<c.tensors<<" "<<c.extension<<" "<<c.full<<" "<<c.center<<" "<<c.canon<<" ranks ";
 for(auto r:c.ranks)cerr<<r<<",";cerr<<"\n";
 return 0;
}

struct Count{uint64_t initial=0,partial=0,tensors=0,lin=0,extensions=0,solutions=0,qsystems=0,qsolutions=0;array<uint64_t,21> ranks{};array<uint64_t,9> ranksC{};};
int main(int argc,char**argv){
 setup();
 if(argc>1&&string(argv[1])=="rank3"){domain_init();return rank3_census(atoi(argv[2]),argc>3?atoi(argv[3]):1,argc>4?atoi(argv[4]):125);}
 if(argc>1&&(string(argv[1])=="relax"||string(argv[1])=="endpoint")){
   domain_init();init_even();
   int start=argc>2?atoi(argv[2]):0, stop=argc>3?atoi(argv[3]):1000000000;
   string st,lab,tt,tensor,ll,linear;
   uint64_t cases=0, interp=0,domains=0,types=0,survivors=0;array<uint64_t,14> visits{};
   while(cin>>st>>lab>>tt>>tensor>>ll>>linear){
      int idx=cases++;if(idx<start||idx>=stop)continue;
      array<V,12>y{};int n=0,k=0;for(char c:lab){if(c==','){y[k++]=vec[n];n=0;}else n=n*10+c-'0';}
      if(k!=12)abort();
      FiberDomain D(T{},V{},y);run_relaxed(D,string(argv[1])=="endpoint");cerr<<"DOMAIN "<<idx<<" "<<D.A.size()<<" "<<D.typepass<<"\n";PairSearch P(D,false);P.run();
      interp+=D.interp;domains+=D.A.size();types+=D.typepass;survivors+=P.survivors;
      for(int i=0;i<=13;i++)visits[i]+=P.visit[i];
      cout<<idx<<" "<<lab<<" interp "<<D.interp<<" domain "<<D.A.size()<<" types "<<D.typepass<<" nodes ";
      for(auto n:P.visit)cout<<n<<",";cout<<" survivors "<<P.survivors<<endl;
   }
   cerr<<"RELAX FINAL "<<cases<<" "<<interp<<" "<<domains<<" "<<types<<" "<<survivors<<" visits ";
   for(auto n:visits)cerr<<n<<",";cerr<<"\n";
   return 0;
 }
 if(argc>1&&string(argv[1])=="domain"){
   domain_init();
   int start=argc>2?atoi(argv[2]):0, stop=argc>3?atoi(argv[3]):1000000000;
   string st,lab,tt,tensor,ll,linear;
   uint64_t cases=0, interp=0,domains=0,types=0,survivors=0;array<uint64_t,14> visits{};
   while(cin>>st>>lab>>tt>>tensor>>ll>>linear){
      int idx=cases++;if(idx<start||idx>=stop)continue;
      array<V,12>y{};int n=0,k=0;for(char c:lab){if(c==','){y[k++]=vec[n];n=0;}else n=n*10+c-'0';}
      if(k!=12||tensor.size()!=20||linear.size()!=4)abort();
      T t;V l;for(int i=0;i<20;i++)t[i]=tensor[i]-'0';for(int i=0;i<4;i++)l[i]=linear[i]-'0';
      if(!check(t,y))abort();
      Lin<4> q;if(!centered(t,y,q))abort();
      FiberDomain D(t,l,y); D.run();PairSearch P(D);P.run();
      interp+=D.interp;domains+=D.A.size();types+=D.typepass;survivors+=P.survivors;
      for(int i=0;i<=13;i++)visits[i]+=P.visit[i];
      cout<<idx<<" "<<lab<<" "<<tensor<<" "<<linear<<" interp "<<D.interp<<" domain "<<D.A.size()<<" types "<<D.typepass<<" nodes ";
      for(auto n:P.visit)cout<<n<<",";cout<<" survivors "<<P.survivors<<endl;
   }
   cerr<<"DOMAIN FINAL "<<cases<<" "<<interp<<" "<<domains<<" "<<types<<" "<<survivors<<" visits ";
   for(auto n:visits)cerr<<n<<",";cerr<<"\n";
   return 0;
 }
 int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):625;
 array<V,12>y{unit[0],unit[0],unit[1],unit[1],unit[2],unit[2],unit[3],unit[3],zero,zero,zero,zero};
 vector<Eq> base,ext;
 for(auto&e:eq){bool known=1,linear=1;for(auto z:e.terms){int k=(z[0]>=10)+(z[1]>=10)+(z[2]>=10);if(k)known=0;if(k>1)linear=0;}if(known)base.push_back(e);else if(linear)ext.push_back(e);}
 cerr<<"equations "<<eq.size()<<" partial "<<base.size()<<" linear extension "<<ext.size()<<"\n";
 Count cnt;
 for(int i=lo;i<hi;i++){y[8]=vec[i];if(!legal(y[8],y,8))continue;
 for(int j=i+1;j<625;j++){y[9]=vec[j];if(!legal(y[9],y,9))continue;cnt.initial++;
 Lin<20> l;
 for(auto&e:base){array<int,21> row{};row[20]=e.rhs;for(auto z:e.terms){auto c=co(y[z[0]],y[z[1]],y[z[2]]);for(int k=0;k<20;k++)row[k]+=c[k];}if(!l.insert(row))break;}
 if(!l.ok)continue;cnt.partial++;cnt.ranks[l.rank]++;
 l.visit([&](T const&t){cnt.tensors++;Lin<8> m;
 for(auto&e:ext){array<int,9> row{};row[8]=e.rhs;
 for(auto z:e.terms){if(z[2]<10)row[8]-=eval(t,y[z[0]],y[z[1]],y[z[2]]);else{int k=4*(z[2]-10);for(int d=0;d<4;d++)row[k+d]+=eval(t,y[z[0]],y[z[1]],unit[d]);}}
 if(!m.insert(row))break;}
 if(!m.ok)return;cnt.lin++;cnt.ranksC[m.rank]++;
 m.visit([&](array<int,8> const&x){cnt.extensions++;for(int d=0;d<4;d++){y[10][d]=x[d];y[11][d]=x[4+d];}
 if(!legal(y[10],y,10)||!legal(y[11],y,11))return;

 if(!check(t,y))return;cnt.solutions++;
 Lin<4> q;if(!centered(t,y,q))return;cnt.qsystems++;
 q.visit([&](V const&l){cnt.qsolutions++;if(canonical_c(y)!=array<int,4>{code(y[8]),code(y[9]),code(y[10]),code(y[11])})return;cout<<"S ";for(auto v:y)cout<<code(v)<<",";cout<<" T ";for(int a:t)cout<<a;cout<<" L ";for(int a:l)cout<<a;cout<<"\n";});

 });
 });
 }
 if(i%20==0)cerr<<"progress "<<i<<" "<<cnt.initial<<" "<<cnt.partial<<" "<<cnt.tensors<<" "<<cnt.lin<<" "<<cnt.extensions<<" "<<cnt.solutions<<" "<<cnt.qsystems<<" "<<cnt.qsolutions<<"\n";
 }
 cerr<<"FINAL "<<cnt.initial<<" "<<cnt.partial<<" "<<cnt.tensors<<" "<<cnt.lin<<" "<<cnt.extensions<<" "<<cnt.solutions<<" "<<cnt.qsystems<<" "<<cnt.qsolutions<<"\n";
 cerr<<"ranks ";for(auto a:cnt.ranks)cerr<<a<<",";cerr<<"\nranksC ";for(auto a:cnt.ranksC)cerr<<a<<",";cerr<<"\n";
}
