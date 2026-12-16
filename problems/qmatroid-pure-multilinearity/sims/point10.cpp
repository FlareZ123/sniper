// Literal codeword-rank obstruction and affine-hull certificates for balanced AU(3,6).
#define main top_main
#include "review10.cpp"
#undef main
#include <bitset>
#include <unordered_map>
using Pair=pair<M,M>;using Dom=bitset<4096>;
vector<int> members(Mask s){vector<int> v;while(s){int x=__builtin_ctzll(s);s&=s-1;v.push_back(x);}return v;}
Mask orth(Mask s){Mask out=0;for(int z=0;z<64;z++){bool ok=true;for(int x:members(s))if(__builtin_parity(z&x)){ok=false;break;}if(ok)out|=Mask(1)<<z;}return out;}
Mask span3(int a,int b,int c){return subspace3(a,b,c)|1;}
struct Compat{
 map<Mask,int> target,used;Tab p{},q{};vector<Pair> out;
 Compat(M a,M b){for(int z=1;z<64;z++)target[orth(span3(z,at(a,z),at(b,z)))]++;}
 void search(int n){if(n==64){assert(used==target);out.push_back({pack(p),pack(q)});return;}
  for(int x=0;x<64;x++)for(int y=0;y<64;y++){
   if(__builtin_popcountll(span3(n,x,y))!=8)continue;
   array<Mask,32> s{};int j=0;
   for(;j<n;j++){int z=n+j;p[z]=p[j]^x;q[z]=q[j]^y;Mask m=span3(z,p[z],q[z]);auto it=target.find(m);if(it==target.end()||used[m]>=it->second)break;s[j]=m;used[m]++;}
   if(j==n)search(n*2);
   for(int k=0;k<j;k++){auto it=used.find(s[k]);if(!--it->second)used.erase(it);}
  }
 }
 void run(){Mask s=0;for(auto [m,c]:target)if(m&2){s=m;break;}assert(s);auto v=members(s);bool found=false;for(int x:v)for(int y:v)if(span3(1,x,y)==s&&!found){p[1]=x;q[1]=y;used[s]=1;found=true;}assert(found);search(2);}
};
// top codeword rank is 2 or 3 for each nonzero pair (u,v).
// Return precisely the (a,d) for which every completion w has rank >=4.
Dom allowed(Mask s,const Tab&p,const Tab&q){Dom d;d.set();auto v=members(s);assert(v.size()==4||v.size()==8);for(int w=0;w<64;w++){
 bool inside=(s>>w)&1;
 if(v.size()==8){if(inside)for(int x:v)for(int y:v)d.reset((p[w]^x)+64*(q[w]^y));}
 else if(inside){for(int x:v)for(int y=0;y<64;y++){d.reset((p[w]^x)+64*(q[w]^y));d.reset((p[w]^y)+64*(q[w]^x));}for(int x=0;x<64;x++)for(int y:v)d.reset((p[w]^x)+64*(q[w]^x^y));}
 else{auto vv=v;for(int x:v)vv.push_back(x^w);for(int x:vv)for(int y:vv)d.reset((p[w]^x)+64*(q[w]^y));}
 }return d;}
// Linear consequences of every allowed point: h dot L(t) = c.
// A certificate is a list of these consequences with XOR left side 0, right side 1.
struct AffEq{int t,h,c;};
using Row=bitset<145>;using Track=bitset<145>; // keep a basis of <=144 original rows plus final contradiction
struct AffineSolver{
 array<Row,144> basis{};array<Track,144> provenance{};vector<AffEq> independent,cert;
 bool add(AffEq e){Row row;for(int i=0;i<12;i++)if(e.t>>i&1)for(int j=0;j<12;j++)if(e.h>>j&1)row.set(i*12+j);row[144]=e.c;Track pr;
  for(int i=143;i>=0;i--)if(row[i]){if(basis[i].any()){row^=basis[i];pr^=provenance[i];}else{pr.set(independent.size());independent.push_back(e);basis[i]=row;provenance[i]=pr;return true;}}
  if(row[144]){for(size_t i=0;i<independent.size();i++)if(pr[i])cert.push_back(independent[i]);cert.push_back(e);return false;}return true;
 }
};
vector<pair<int,int>> affineeqs(const Dom&d){vector<pair<int,int>> out;if(d.none()){out.push_back({0,1});return out;}
 int x=0;while(!d[x])x++;array<int,12> bs{};for(int y=x+1;y<4096;y++)if(d[y]){int z=x^y;while(z){int i=31-__builtin_clz(z);if(bs[i])z^=bs[i];else{bs[i]=z;break;}}}
 // enumerate all h orthogonal to the difference span; keep basis only
 array<int,12> hs{};for(int h=1;h<4096;h++){bool ok=true;for(int r:bs)if(__builtin_parity(h&r)){ok=false;break;}if(!ok)continue;int z=h;while(z){int i=31-__builtin_clz(z);if(hs[i])z^=hs[i];else{hs[i]=z;out.push_back({h,__builtin_parity(h&x)});break;}}}return out;
}
struct Lift{
 M a,b,p,q;Tab av,bv,pv,qv;array<Mask,4096> supports{};map<Mask,Dom> domains;vector<int> order;
 Lift(M aa,M bb,M pp,M qq):a(transpose(aa)),b(transpose(bb)),p(pp),q(qq),av(tab(a)),bv(tab(b)),pv(tab(p)),qv(tab(q)){
  for(int t=1;t<4096;t++){int u=t&63,v=t>>6;Mask s=span3(u,v,av[u]^bv[v]);supports[t]=s;if(!domains.count(s))domains.emplace(s,allowed(s,pv,qv));order.push_back(t);}
  sort(order.begin(),order.end(),[&](int i,int j){auto x=domain(i).count(),y=domain(j).count();return x==y?i<j:x<y;});
 }
 const Dom& domain(int t)const{return domains.at(supports[t]);}
 bool affine(vector<AffEq>& cert){AffineSolver solver;map<Mask,vector<pair<int,int>>> eqs;for(auto& [s,d]:domains)eqs.emplace(s,affineeqs(d));for(int t:order)for(auto [h,c]:eqs[supports[t]])if(!solver.add({t,h,c})){cert=solver.cert;return false;}return true;}
 // Enumerate the restriction to one coordinate axis using an arbitrary basis,
 // chosen greedily for smallest pointwise domains. Every new sum is tested.
 using Table=array<uint16_t,64>;
 vector<Table> axis(int shift,uint64_t &nodes){vector<Table> out;Table values{};array<int,64> vs{};array<int,6> bs{};Mask done=1;int n=1;
  for(int k=0;k<6;k++){int x=0;size_t best=4097;for(int v=1;v<64;v++)if(!(done>>v&1)){size_t c=domain(v<<shift).count();if(c<best){best=c;x=v;}}assert(x);bs[k]=x;for(int j=0;j<n;j++){vs[n+j]=vs[j]^x;done|=Mask(1)<<vs[n+j];}n*=2;}
  auto go=[&](auto&&self,int n,int k)->void{nodes++;if(n==64){out.push_back(values);return;}int x=bs[k];const Dom &d=domain(x<<shift);for(int y=0;y<4096;y++)if(d[y]){bool ok=true;for(int j=0;j<n;j++){int z=vs[n+j],w=values[vs[j]]^y;if(!domain(z<<shift)[w]){ok=false;break;}values[z]=w;}if(ok)self(self,n*2,k+1);}};go(go,1,0);return out;
 }
 int exact(uint64_t&nodes,uint64_t&cross,uint64_t&joint){auto u=axis(0,nodes);if(u.empty())return 0;auto v=axis(6,nodes);if(v.empty())return 0;vector<int> mixed2,mixed3;for(int t:order)if((t&63)&&(t>>6)){if(__builtin_popcountll(supports[t])==4)mixed2.push_back(t);else mixed3.push_back(t);}for(auto& x:u)for(auto& y:v){cross++;bool ok=true;for(int t:mixed2)if(!domain(t)[x[t&63]^y[t>>6]]){ok=false;break;}if(!ok)continue;joint++;for(int t:mixed3)if(!domain(t)[x[t&63]^y[t>>6]]){ok=false;break;}if(ok)return 3;}return joint?2:1;}
};
bool common(M aa,M bb,M p,M q){M a=transpose(aa),b=transpose(bb);set<M>s,t;for(int k=0;k<8;k++){s.insert(((k&1)?Id:0)^((k&2)?a:0)^((k&4)?b:0));t.insert(((k&1)?Id:0)^((k&2)?p:0)^((k&4)?q:0));}if(s!=t)return false;for(M x:s)for(M y:s)if(!s.count(product(x,y)))return false;return true;}
int main(int argc,char**argv){assert(argc>=3);ifstream f(argv[1]);ofstream certificates(argv[2]);ofstream pairfile("pairs10.txt");int tops=0,compatible=0,pairs=0,af=0,common_count=0;array<int,4> count{};M a,b;while(f>>a>>b){tops++;Compat s(a,b);s.run();if(!s.out.empty())compatible++;for(auto [p,q]:s.out){pairs++;pairfile<<a<<" "<<b<<" "<<p<<" "<<q<<"\n";if(common(a,b,p,q)){common_count++;cout<<pairs<<" common\n";continue;}Lift l(a,b,p,q);vector<AffEq> cert;bool solv=l.affine(cert);if(!solv){af++;certificates<<a<<" "<<b<<" "<<p<<" "<<q<<" "<<cert.size();for(auto e:cert)certificates<<" "<<e.t<<" "<<e.h<<" "<<e.c;certificates<<"\n";}uint64_t nodes=0,cross=0,joint=0;int st=l.exact(nodes,cross,joint);count[st]++;cout<<pairs<<" class="<<st<<" affine="<<(!solv)<<" cert="<<cert.size()<<" nodes="<<nodes<<" cross="<<cross<<" joint="<<joint<<"\n";cout.flush();}}
 cout<<"TOTAL tops="<<tops<<" compatible="<<compatible<<" pairs="<<pairs<<" affine="<<af<<" common="<<common_count<<" local="<<count[0]<<" mixed2="<<count[1]<<" mixed3="<<count[2]<<" wins="<<count[3]<<"\n";}
