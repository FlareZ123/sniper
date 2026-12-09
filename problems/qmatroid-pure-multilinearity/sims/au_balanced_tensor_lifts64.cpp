#define main top64_main
#include "au_balanced_tensor_top64.cpp"
#undef main
#include <bitset>
using Map=std::array<uint16_t,64>;
Mat unpack64(Bits v){Mat r;for(int i=0;i<6;i++)r[i]=(v>>(6*i))&63;return r;}
Mat tr(const Mat& a){Mat r{};for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(a[i]>>j&1)r[j]|=1<<i;return r;}
int evaltop(const Mat& a,const Mat& b,int x,int u,int v){int r=0;if(x&1)r^=u;if(x&2)r^=v;if(x&4)r^=action(a,u)^action(b,v);return r;}
struct Local {
 array<int,64> u{},v{};array<bitset<4096>,64> good;array<vector<uint16_t>,64> list;long long nodes=0;
 Local(const Mat&a,const Mat&b,const Mat&p,const Mat&q,int x){
  // Enumerate the actual top-line kernel, rather than computing a matrix inverse.
  bool use_u=(x&2)||(x&4);array<bool,64> seen{};
  for(int s=0;s<64;s++)for(int t=0;t<64;t++)if(!evaltop(a,b,x,s,t)){int z=use_u?s:t;assert(!seen[z]);seen[z]=true;u[z]=s;v[z]=t;}for(bool z:seen)assert(z);
  for(int z=1;z<64;z++){
   set<int> shifts;for(int y=0;y<8;y++)shifts.insert(evaltop(a,b,y,u[z],v[z]));assert(shifts.size()==4);
   bitset<4096> bad;
   // Three bottom planes containing the first bottom basis vector. The first
   // equation forces w to be a top shift. The second gives a bad linear value.
   array<Bits,4> bad_value{};for(int r=1;r<4;r++)for(int w:shifts)for(int s:shifts){int h=s;if(r&1)h^=action(p,w);if(r&2)h^=action(q,w);bad_value[r]|=Bits(1)<<h;}
   for(int f=0;f<64;f++)for(int g=0;g<64;g++)if((bad_value[1]>>f&1)||(bad_value[2]>>g&1)||(bad_value[3]>>(f^g)&1))bad.set(f|(g<<6));
   // Four bottom planes disjoint from the first basis line: graphs over the
   // other two coordinates. For every w and every two shifts, solve literally
   // for the two lift values. This checks both simultaneous zero equations.
   for(int e=0;e<2;e++)for(int f=0;f<2;f++)for(int w=0;w<64;w++)for(int s:shifts)for(int t:shifts){int c=action(p,w)^(e?w:0)^s,d=action(q,w)^(f?w:0)^t;bad.set(c|(d<<6));}
   good[z]=~bad;for(int c=0;c<4096;c++)if(good[z].test(c))list[z].push_back(c);
  }
 }
 vector<Map> solve(){for(int z=1;z<64;z++)if(list[z].empty())return {};
  array<int,64> span{};array<int,6> b{};int n=1;for(int d=0;d<6;d++){Bits mask=0;for(int j=0;j<n;j++)mask|=Bits(1)<<span[j];int best=0;for(int z=1;z<64;z++)if(!(mask>>z&1)&&(!best||list[z].size()<list[best].size()))best=z;assert(best);b[d]=best;for(int j=0;j<n;j++)span[n+j]=span[j]^best;n*=2;}
  vector<Map> out;Map val{};auto dfs=[&](auto&&self,int d)->void{nodes++;if(d==6){out.push_back(val);return;}int n=1<<d;for(int y:list[b[d]]){bool ok=true;for(int j=0;j<n;j++){int w=span[n+j],h=y^val[span[j]];if(!good[w].test(h)){ok=false;break;}val[w]=h;}if(ok)self(self,d+1);}};dfs(dfs,0);return out;
 }
};
// Full evaluation of a ground graph on the 18-dimensional code parameter space.
// This does not use a Schur complement or eliminate the bottom variable.
int rank18(array<unsigned,18> a){array<unsigned,18> pivot{};int n=0;for(unsigned x:a){while(x){int j=__builtin_ctz(x);if(pivot[j])x^=pivot[j];else{pivot[j]=x;n++;break;}}}return n;}
bool graphcheck(const Mat&a,const Mat&b,const Mat&p,const Mat&q,const Map&ce,const Map&df){
 for(int x0=0;x0<8;x0++)for(int x1=0;x1<8;x1++)for(int x2=0;x2<8;x2++){
  array<unsigned,18> col{};for(int i=0;i<18;i++){int u=i<6?1<<i:0,v=i>=6&&i<12?1<<(i-6):0,w=i>=12?1<<(i-12):0;int t=ce[u]^df[v];int r0=w^evaltop(a,b,x0,u,v),r1=action(p,w)^(t&63)^evaltop(a,b,x1,u,v),r2=action(q,w)^(t>>6)^evaltop(a,b,x2,u,v);col[i]=r0|(r1<<6)|(r2<<12);}if(rank18(col)!=18)return false;
 }return true;
}
bool same_field(const Mat&a,const Mat&b,const Mat&p,const Mat&q){set<Mat> u,w;for(int k=0;k<8;k++){Mat x{},y{};if(k&1)x=y=Id;if(k&2){x=mxor(x,a);y=mxor(y,p);}if(k&4){x=mxor(x,b);y=mxor(y,q);}u.insert(x);w.insert(y);}if(u!=w||u.size()!=8)return false;for(auto x:u)for(auto y:u)if(!u.count(mul(x,y))||mul(x,y)!=mul(y,x))return false;return true;}
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);Bits ap,bp,pp,qp;long long ncase=0,field=0,empty=0,jempty=0,gempty=0,wins=0,nodes=0,njoint=0,ngraph=0;while(in>>ap>>bp>>pp>>qp){ncase++;Mat a=tr(unpack64(ap)),b=tr(unpack64(bp)),p=unpack64(pp),q=unpack64(qp);if(same_field(a,b,p,q)){field++;cout<<"CASE "<<ncase<<" common H"<<endl;continue;}
 Local l1(a,b,p,q,1),l2(a,b,p,q,2);auto df=l1.solve(),ce=l2.solve();nodes+=l1.nodes+l2.nodes;cout<<"CASE "<<ncase<<" local="<<df.size()<<','<<ce.size()<<flush;if(ce.empty()||df.empty()){empty++;cout<<" EMPTY"<<endl;continue;}
 vector<Local> ls;for(int x=3;x<8;x++)ls.emplace_back(a,b,p,q,x);struct Check{int k,z,n;};vector<Check> ck;for(int k=0;k<5;k++)for(int z=1;z<64;z++)ck.push_back({k,z,(int)ls[k].list[z].size()});sort(ck.begin(),ck.end(),[](auto a,auto b){return a.n<b.n;});long long joint=0,win=0;
 for(auto& c:ce)for(auto& d:df){njoint++;bool ok=true;for(auto [k,z,n]:ck){auto& l=ls[k];if(!l.good[z].test(c[l.u[z]]^d[l.v[z]])){ok=false;break;}}if(ok){joint++;ngraph++;if(graphcheck(a,b,p,q,c,d)){win++;wins++;cerr<<"SURVIVOR "<<ap<<' '<<bp<<' '<<pp<<' '<<qp<<endl;}}}
 if(!joint)jempty++;else if(!win)gempty++;cout<<" joint="<<joint<<" win="<<win<<endl;
 }cout<<"TOTAL cases="<<ncase<<" common="<<field<<" localEmpty="<<empty<<" jointEmpty="<<jempty<<" graphEmpty="<<gempty<<" wins="<<wins<<" nodes="<<nodes<<" quadruples="<<njoint<<" graph="<<ngraph<<endl;
}
