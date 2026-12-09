// Reuses the exact F_5 linear algebra and two-fiber grid helpers.
#define main rectangle_seven31_main
#include "rectangle_seven31.cpp"
#undef main
#include <functional>
#include <map>
struct Test3{Prof p;vector<pair<int,int>>cols;int hi,sign;};
vector<Test3> tests3(bool low,int base){
 int g=4,h=8,k=12;vector<int>O;for(int j=4;j<16;j++)if(j!=g&&j!=h&&j!=k)O.push_back(j);array<int,16>wm{};for(int w=0;w<16;w++)for(int j=0;j<9;j++)wm[w]|=par(w,O[j])<<j;
 set<Prof>opts;vector<Test3>ret;
 for(int K=0;K<512;K++){Prof d;d.fill(-1);int s=base+__builtin_popcount((unsigned)K);for(int a=0;a<16;a++){int bb=2*par(a,g)+par(a,h),p=s%2;int z=16-base-__builtin_popcount((unsigned)(K^wm[a]));z-=(z-p+20)%2;d[2*bb+p]=max(d[2*bb+p],z);}if(!opts.insert(d).second)continue;array<int,4>n{};for(int b=0;b<4;b++)for(auto a:points)if(deg(a)<=d[2*b+deg(a)%2])n[b]++;int hi=low?max_element(n.begin(),n.end())-n.begin():-1;Test3 t{d,{},hi,s%2?-1:1};for(int b=0;b<4;b++)if(b!=hi)for(int j=0;j<625;j++)if(deg(points[j])<=d[2*b+deg(points[j])%2])t.cols.push_back({b,j});ret.push_back(move(t));}
 vector<Test3>out;for(auto&p:ret){bool minimal=true;for(auto&q:ret)if(p.hi==q.hi&&p.sign==q.sign&&p.p!=q.p){bool le=true,lt=false;for(int j=0;j<8;j++)if(j/2!=p.hi){if(q.p[j]>p.p[j])le=false;if(q.p[j]<p.p[j])lt=true;}if(le&&lt){minimal=false;break;}}if(minimal)out.push_back(p);}sort(out.begin(),out.end(),[](auto&a,auto&b){return a.cols.size()<b.cols.size();});return out;
}
int bidx3(int p){int r=p&1;return 2*((p>>2)^r)+(((p>>1)&1)^r);}
using Mem3=array<uint8_t,625>;
Mem3 member3(const vector<Vec>&g,const vector<Vec>&h,const vector<Vec>&k,Vec sg,Vec sh,Vec sk){Mem3 mem{};for(auto u:g)for(auto v:h)for(auto w:k){Vec a=add(u,scale(sg,-3)),b=add(v,scale(sh,-3)),c=add(w,scale(sk,-3));for(int p=0;p<8;p++)mem[id(add(add(scale(a,p&4?-1:1),scale(b,p&2?-1:1)),scale(c,p&1?-1:1)))]|=1<<p;}return mem;}
bool test3(const Mem3&mem,int x0,int x1,const Test3&t){
 Mat A;bool nonzero=false;int hi=t.hi;
 for(int i=0;i<625;i++){int b=mem[i];if(!b)continue;auto rhs=[&](int q){return (q==0&&i==x0?1:q==7&&i==x1?t.sign:0)*(hi>=0&&par(bidx3(q),hi)?-1:1);};int p=__builtin_ctz((unsigned)b);int rp=hi>=0?rhs(p):0;if(hi>=0)b^=1<<p;
 while(b){int q=__builtin_ctz((unsigned)b);b^=1<<q;int r=m(rhs(q)-rp);if(r)nonzero=true;vector<uint8_t>row;row.reserve(t.cols.size()+1);for(auto[k,j]:t.cols){int s=hi<0?(par(bidx3(q),k)?-1:1):(par(bidx3(q),k^hi)?-1:1)-(par(bidx3(p),k^hi)?-1:1);row.push_back(m(s*EV[i][j]));}row.push_back(r);A.push_back(move(row));}
 }return !nonzero||consistent(A);
}
const set<pair<int,int>> rels={{45,145},{45,525},{105,225},{105,505},{145,45},{145,225},{225,105},{225,145},{505,105},{505,525},{525,45},{525,505}};
int main(int argc,char**argv){
 int pw[5][5];for(int i=0;i<5;i++){pw[i][0]=1;for(int j=1;j<5;j++)pw[i][j]=pw[i][j-1]*i%5;}for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++)points.push_back({a,b,c,d});EV.assign(625,vector<uint8_t>(625));for(int i=0;i<625;i++)for(int j=0;j<625;j++){int z=1;for(int k=0;k<4;k++)z=z*pw[points[i][k]][points[j][k]]%5;EV[i][j]=z;}
 int G=argc>1?atoi(argv[1]):0,H=argc>2?atoi(argv[2]):0,mode=argc>3?atoi(argv[3]):0;assert(G>=0&&G<2&&H>=0&&H<2);Vec hs;auto g=grid(G),h0=hgrid(H,hs);
 if(mode==0){auto t0=tests(4,5),t1=tests(4,8);int n=0,same=0,cross=0;auto W=plane(1,1);for(auto a:W)for(auto b:W)if(independent(a,b)){n++;Triple v={e4,add(e4,a),add(e4,b)};auto h=tf(h0,v);Vec sh=tf(hs,v);bool u=joint(g,h,sig[G],sh,t0),w=joint(g,h,sig[G],sh,t1);same+=u;cross+=w;assert(w==(rels.count({id(a),id(b)})!=0));assert(u==(G==1&&w));}assert(n==480&&same==12*G&&cross==12);cout<<"TOTAL "<<n<<" same "<<same<<" cross "<<cross<<"\n";return 0;}
 int n=mode,base=6-(n-1)/2;assert(n==1||n==3||n==5||n==7);auto lt=tests3(true,base),tt=tests3(false,base);cerr<<"tests "<<lt.size()<<" "<<tt.size()<<"\n";int total=0,nzero=0,nlow=0,nfull=0;map<pair<int,int>,vector<int>>allow;
 if(n>1){string line;while(cin>>line){if(line=="TOTAL")break;assert(line=="SURVIVE");int i,j,z;cin>>i>>j>>z;allow[{i,j}].push_back(z);}}
 for(auto [i,j]:rels){Triple v={e4,add(e4,points[i]),add(e4,points[j])};auto h=tf(h0,v);Vec sh=tf(hs,v);vector<int>labs;if(n==1){for(int z=1;z<625;z++)labs.push_back(z);}else labs=allow[{i,j}];
 vector<int>seq;set<int>forbidden[2];if(n>1)for(auto u:g)for(auto v:h){forbidden[0].insert(id(scale(add(u,v),-1)));forbidden[1].insert(id(add(add(u,v),scale(add(sig[G],sh),-1))));}
 auto run=[&](){total++;Vec sk{};for(int z:seq)sk=add(sk,points[z]);set<Vec>ks;for(int a=0;a<(1<<n);a++){Vec w{};for(int b=0;b<n;b++)if(a>>b&1)w=add(w,points[seq[b]]);int r=__builtin_popcount((unsigned)a)%2;if(a&&n>1&&forbidden[r].count(id(w))){nzero++;return;}if(!r)ks.insert(w);}
 vector<Vec>kg(ks.begin(),ks.end());Vec x=scale(add(add(sig[G],sh),sk),-3);auto mem=member3(g,h,kg,sig[G],sh,sk);for(auto&t:lt)if(!test3(mem,id(x),id(scale(x,-1)),t))return;nlow++;for(auto&t:tt)if(!test3(mem,id(x),id(scale(x,-1)),t))return;nfull++;cout<<"SURVIVE "<<i<<" "<<j;for(int z:seq)cout<<" "<<z;cout<<"\n"<<flush;};
 function<void(int)>rec=[&](int a){if((int)seq.size()==n){run();return;}for(int b=a;b<(int)labs.size();b++){seq.push_back(labs[b]);rec(b);seq.pop_back();}};rec(0);cerr<<"REL "<<i<<" "<<j<<" total "<<total<<" zero "<<nzero<<" low "<<nlow<<" full "<<nfull<<"\n";
 }cout<<"TOTAL "<<total<<" zero "<<nzero<<" low "<<nlow<<" full "<<nfull<<"\n";
}
