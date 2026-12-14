#include <bits/stdc++.h>
using namespace std;using U=uint64_t;
const int N=12;
int shape[4][12]={{1,1,5,5,25,25,31,31,26,26,30,30},{1,1,5,5,25,25,31,31,26,26,120,120},{1,1,5,20,25,25,34,121,29,101,30,30},{1,1,5,22,25,27,106,109,101,26,105,47}};
int addtab[125][125],neg[125],inv[]={0,1,3,2,4};
struct Row{vector<array<U,4>> w; int rhs=0;Row(int k):w(k){};};
void setval(Row&r,int col,int v){if(v)r.w[col/64][v-1]|=1ULL<<(col%64);}
int getval(const Row&r,int col){for(int v=1;v<5;v++)if((r.w[col/64][v-1]>>(col%64))&1)return v;return 0;}
void scale(Row&r,int s){if(s==1)return;for(auto&a:r.w){auto b=a;for(int v=1;v<=4;v++)a[(v*s)%5-1]=b[v-1];}r.rhs=r.rhs*s%5;}
void addscaled(Row&a,const Row&b,int s,int from){a.rhs=(a.rhs+b.rhs*s)%5;for(int k=from;k<(int)a.w.size();k++){auto x=a.w[k],y=b.w[k];array<U,5>xx{~(x[0]|x[1]|x[2]|x[3]),x[0],x[1],x[2],x[3]},yy{~(y[0]|y[1]|y[2]|y[3]),0,0,0,0};for(int v=1;v<5;v++)yy[v*s%5]=y[v-1];for(int c=1;c<5;c++)a.w[k][c-1]=(xx[0]&yy[c])|(xx[1]&yy[(c+4)%5])|(xx[2]&yy[(c+3)%5])|(xx[3]&yy[(c+2)%5])|(xx[4]&yy[(c+1)%5]);}}
struct History{U key;int sc;vector<pair<int,int>> op;};
struct Solver{
 vector<unique_ptr<Row>> piv;vector<int> idx;vector<History> hist;
 vector<pair<U,int>> dual;int rank=0;long long ops=0;
 Solver(int n):piv(n),idx(n,-1){};
 bool put(Row&r,U key){
  vector<pair<int,int>> path;
  for(int k=0;k<(int)r.w.size();k++)while(true){auto&a=r.w[k];U occ=a[0]|a[1]|a[2]|a[3];if(!occ)break;int j=k*64+__builtin_ctzll(occ),v=getval(r,j);
   if(piv[j]){addscaled(r,*piv[j],5-v,k);path.emplace_back(idx[j],5-v);ops++;}
   else{scale(r,inv[v]);piv[j]=make_unique<Row>(move(r));idx[j]=rank++;hist.push_back({key,inv[v],move(path)});return true;}
  }
  if(!r.rhs)return true;
  // Reverse substitute the triangular history to recover a linear
  // combination of ORIGINAL rows. No bit-sliced arithmetic is used here.
  vector<int>w(rank);for(auto [j,c]:path)w[j]=(w[j]+c)%5;
  dual={{key,1}};
  for(int j=rank-1;j>=0;j--){int c=w[j]*hist[j].sc%5;if(!c)continue;dual.emplace_back(hist[j].key,c);for(auto [k,a]:hist[j].op)w[k]=(w[k]+c*a)%5;}
  return false;
 }
};
struct Group{int size,bin,u;};vector<Group> groups;using Mono=array<int,4>;vector<Mono> monomials;int G; vector<int> freevars;
void monogen(int i,int rem,int start,Mono&m){if(rem==0){monomials.push_back(m);return;}for(int j=start;j<G;j++){if(!freevars[j])continue; int count=0;for(int k=0;k<i;k++)if(m[k]==j)count++;if(count==groups[j].size)continue;m[i]=j;monogen(i+1,rem-1,j,m);m[i]=-1;}}
// Check a dual witness against the literal quotient, count bounds and
// every even monomial of degree <=4 in the free grid coordinates.
// This verification uses scalar modular arithmetic, not the row solver.
long long checkdual(const vector<pair<U,int>>&dual){
 int end=0;vector<int> weights;vector<array<int,20>> nodes;
 for(auto [key,w]:dual){assert(w>0&&w<5);int b=0,u=0;array<int,20>x{};bool empty=true,full=true;
  for(int i=0;i<G;i++){int k=key>>(3*i)&7;auto g=groups[i];assert(k<=g.size);empty&=(k==0);full&=(k==g.size);if(k&1)b^=g.bin;
   // Deliberately compute component sums without the meet-in-middle table.
   int v=u,t=g.u,z=0;for(int p=1;p<125;p*=5,v/=5,t/=5)z+=((v%5+k*(t%5))%5)*p;u=z;
   x[i]=(k+5-3*g.size%5)%5;
  }assert(b==0&&u==0);if(empty||full)end=(end+w)%5;nodes.push_back(x);weights.push_back(w);
 }
 assert(end!=0);
 auto moment=[&](int a,int b,int c,int d){unsigned sum=0;for(size_t r=0;r<nodes.size();r++){auto&x=nodes[r];unsigned v=weights[r];if(a>=0)v*=x[a];if(b>=0)v*=x[b];if(c>=0)v*=x[c];if(d>=0)v*=x[d];sum+=v;}assert(sum%5==0);};
 // Include all exponents, even ones above node degree caps. Node
 // reduction ensures these moments must also vanish.
 moment(-1,-1,-1,-1);
 for(int a=0;a<G;a++)if(freevars[a])for(int b=a;b<G;b++)if(freevars[b]){
  moment(a,b,-1,-1);
  for(int c=b;c<G;c++)if(freevars[c])for(int d=c;d<G;d++)if(freevars[d])moment(a,b,c,d);
 }
 return dual.size();
}
vector<U> half[2000];vector<U> points;
void rec(int i,int end,U key,int b,int u,bool first){if(i==end){int k=b*125+u;if(first)half[k].push_back(key);else for(U x:half[b*125+neg[u]])points.push_back(x|key);return;}auto g=groups[i];for(int k=0,v=u;k<=g.size;k++,v=addtab[v][g.u])rec(i+1,end,key|((U)k<<(3*i)),b^((k&1)?g.bin:0),v,first);}
int totalbits(U x){int s=0;for(int i=0;i<G;i++)s+=x>>(3*i)&7;return s;}
bool test(const array<int,N>&m,int s,bool verbose){groups.clear();for(int i=0;i<N;i++){int n=2*m[i]+1;while(n>4){groups.push_back({4,i+4,shape[s][i]});n-=4;}groups.push_back({n,i+4,shape[s][i]});}G=groups.size();assert(G<=18); // max 6 high fibers +12
// On the centered zero-projection grid the three independent pivot
// coordinates are homogeneous linear functions of the remaining ones.
vector<int> order(G); iota(order.begin(),order.end(),0);
stable_sort(order.begin(),order.end(),[](int a,int b){return groups[a].size>groups[b].size;});
freevars.assign(G,1); bool span[125]={}; span[0]=true; int pivots=0;
for(int j:order)if(!span[groups[j].u]){freevars[j]=0;pivots++;bool old[125];copy(span,span+125,old);for(int i=0;i<125;i++)if(old[i])for(int t=1,u=addtab[i][groups[j].u];t<5;t++,u=addtab[u][groups[j].u])span[u]=true;}
assert(pivots==3);
monomials.clear();Mono a{-1,-1,-1,-1};monogen(0,0,0,a);monogen(0,2,0,a);monogen(0,4,0,a);int vars=monomials.size(),words=(vars+63)/64;Solver solve(vars);for(auto&h:half)h.clear();points.clear();int split=G/2;rec(0,split,0,0,0,true);rec(split,G,0,0,0,false);U full=0;for(int i=0;i<G;i++)full|=(U)groups[i].size<<(3*i);assert(find(points.begin(),points.end(),0)!=points.end()&&find(points.begin(),points.end(),full)!=points.end());
// Complement quotient: retain smaller key. Put endpoint first, then rows in a deterministic pseudo-random order, or small total first.
vector<U> ps;for(U k:points)if(k<=full-k)ps.push_back(k);sort(ps.begin(),ps.end(),[](U a,U b){auto ka=pair(totalbits(a),a),kb=pair(totalbits(b),b);return ka<kb;});assert(ps[0]==0);int nrows=0;for(U k:ps){Row r(words);r.rhs=(k==0);int x[20];for(int i=0;i<G;i++)x[i]=((int)(k>>(3*i)&7)+5-(3*groups[i].size)%5)%5;for(int j=0;j<vars;j++){int v=1;for(int i:monomials[j]){if(i==-1)break;v=v*x[i]%5;}setval(r,j,v);}nrows++;if(!solve.put(r,k)){long long cert=checkdual(solve.dual);
if(getenv("EXPORT_DUAL")){ofstream out(getenv("EXPORT_DUAL"));out<<G<<"\n";for(int i=0;i<G;i++)out<<groups[i].size<<' '<<groups[i].bin<<' '<<groups[i].u<<' '<<freevars[i]<<'\n';out<<cert<<"\n";for(auto [p,w]:solve.dual)out<<p<<' '<<w<<'\n';}
if(verbose)cout<<"EXCLUDED G="<<G<<" vars="<<vars<<" points="<<ps.size()<<" rows="<<nrows<<" rank="<<solve.rank<<" ops="<<solve.ops<<" certificate="<<cert<<"\n";return false;}}
if(verbose)cout<<"PASS G="<<G<<" vars="<<vars<<" points="<<ps.size()<<" rows="<<nrows<<" rank="<<solve.rank<<" ops="<<solve.ops<<"\n";return true;}
int main(int argc,char**argv){for(int i=0;i<125;i++){int a=i,b=0;for(int k=0,p=1;k<3;k++,p*=5,a/=5)b+=(5-a%5)%5*p;neg[i]=b;for(int j=0;j<125;j++){int a=i,b=j,c=0,p=1;for(int k=0;k<3;k++,p*=5,a/=5,b/=5)c+=((a%5+b%5)%5)*p;addtab[i][j]=c;}}int s=atoi(argv[1]),start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):start+1;ifstream pf("profiles"+to_string(s)+(argc>4?argv[4]:"")+".txt");int i=0,pass=0,fail=0;array<int,N> m;while(pf>>m[0]){for(int j=1;j<N;j++)pf>>m[j];if(i>=end)break;if(i>=start){cout<<i<<" ";cout.flush();bool ok=test(m,s,true);if(ok)pass++;else fail++;cout.flush();}i++;}cout<<"shape="<<s<<" pass="<<pass<<" excluded="<<fail<<"\n";}
