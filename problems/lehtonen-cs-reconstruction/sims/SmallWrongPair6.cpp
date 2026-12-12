// Exact order-complete nonpure pair-replacement certificate, Agent 6.
// C++17, no external dependencies. Compile: c++ -O3 -std=c++17 SmallWrongPair6.cpp -o check
// Run ./check (assertions must be enabled). All computations are integer/equality operations.
#include <bits/stdc++.h>
using namespace std;
using P=pair<int,int>;
using Key=uint64_t;
struct Space {
 int n,q,N; vector<vector<int>> counts,orders; unordered_map<Key,int> ids; vector<vector<int>> sw; vector<P> sym; vector<int> shapes;
 Key key(const vector<int>&c,const vector<int>&s)const { Key a=0,b=0; for(int i=0;i<q;i++)a|=Key(c[i])<<(4*i);for(int i=0;i<(int)s.size();i++)b|=Key(s[i]+1)<<(3*i);return (a<<(3*q))|b; }
 int id(const vector<int>&c,const vector<int>&s)const{auto it=ids.find(key(c,s));assert(it!=ids.end());return it->second;}
 void gen(vector<int>&c,int pos,int left){if(pos==q){if(left)return; vector<int>s;for(int i=0;i<q;i++)if(c[i]==1)s.push_back(i);do{ids[key(c,s)]=counts.size();counts.push_back(c);orders.push_back(s);}while(next_permutation(s.begin(),s.end()));return;}for(int x=1;x<=left-q+pos+1;x++){c[pos]=x;gen(c,pos+1,left-x);}}
 Space(int n_,int q_):n(n_),q(q_){vector<int>c(q);gen(c,0,n);N=counts.size();sw.assign(q-1,vector<int>(N));for(int i=0;i<N;i++){for(int t=0;t<q-1;t++){auto c=counts[i],s=orders[i];swap(c[t],c[t+1]);for(int&x:s){if(x==t)x=t+1;else if(x==t+1)x=t;}sw[t][i]=id(c,s);}if(is_sorted(counts[i].begin(),counts[i].end())&&is_sorted(orders[i].begin(),orders[i].end())){shapes.push_back(i);auto s=orders[i];for(int j=0;j+1<(int)s.size();j++){swap(s[j],s[j+1]);sym.emplace_back(i,id(counts[i],s));swap(s[j],s[j+1]);}}}}
 int relabel(int i,const vector<int>&perm)const{vector<int>c(q),s=orders[i];for(int j=0;j<q;j++)c[perm[j]]=counts[i][j];for(int&x:s)x=perm[x];return id(c,s);}
};
struct Rel {
 const Space* sp; vector<int> p; vector<P> gen; int ng;
 Rel(const Space&S):sp(&S),p(S.N,-1),ng(S.N){}
 int root(int i)const{while(p[i]>=0)i=p[i];return i;}
 int rt(int i){if(p[i]<0)return i;return p[i]=rt(p[i]);}
 bool eq(int i,int j)const{return root(i)==root(j);}
 // Equivariant equivalence closure by adjacent alphabet transpositions.
 bool add(int i,int j){if(rt(i)==rt(j))return false;gen.emplace_back(i,j);vector<P> Q={{i,j}};for(size_t z=0;z<Q.size();z++){auto[x,y]=Q[z];int a=rt(x),b=rt(y);if(a==b)continue;if(p[a]>p[b])swap(a,b);p[a]+=p[b];p[b]=a;ng--;for(auto&t:sp->sw)Q.emplace_back(t[x],t[y]);}return true;}
 bool symmetric()const{for(auto[a,b]:sp->sym)if(!eq(a,b))return false;return true;}
 bool contains(const Rel&r)const{for(auto[a,b]:r.gen)if(!eq(a,b))return false;return true;}
 void join(const Rel&r){for(auto[a,b]:r.gen)add(a,b);}
};
struct Bucket {int left,right;unsigned mask;int len;};
struct ProfileData{
 const Space&sp;vector<P>v;vector<int> lo,ru;vector<Bucket> b; vector<vector<int>> bm; Rel base; vector<int> relmap;
 int h;vector<int> w; unordered_map<Key,int> reps;
 ProfileData(const Space&S,vector<P> V,vector<int>L):sp(S),v(move(V)),lo(move(L)),base(S){h=v.size();for(int i=0;i<h;i++)if(v[i].second==1)ru.push_back(i);w.resize(h);bm.resize(1<<ru.size()); relmap.resize(h,-1);for(int i=0;i<(int)ru.size();i++)relmap[ru[i]]=i; w[0]=0;words(1,1);}
 // Restricted growth words: exactly one representative per alphabet orbit.
 void words(int pos,int used){if(pos==h){if(used==sp.q)visit();return;}if(used+h-pos<sp.q)return;for(int a=0;a<min(used+1,sp.q);a++){w[pos]=a;words(pos+1,max(used,a+1));}}
 void visit(){int q=sp.q;vector<int>A(q),B(q),s,perm(q,-1),t;for(int i=0;i<h;i++){A[w[i]]+=v[i].first;B[w[i]]+=v[i].second;}for(int i:lo)if(A[w[i]]==1)s.push_back(w[i]);unsigned mask=0;int len=0;for(int i:ru)if(B[w[i]]==1){mask|=1u<<relmap[i];perm[w[i]]=len++;}vector<int>rest;for(int i=0;i<q;i++)if(perm[i]<0)rest.push_back(i);sort(rest.begin(),rest.end(),[&](int a,int b){return P(B[a],a)<P(B[b],b);});for(int i=0;i<(int)rest.size();i++)perm[rest[i]]=len+i;vector<int> AA(q),BB(q);for(int i=0;i<q;i++){AA[perm[i]]=A[i];BB[perm[i]]=B[i];}for(int&x:s)x=perm[x];for(int i=0;i<len;i++)t.push_back(i);int l=sp.id(AA,s),r=sp.id(BB,t);Key K=(Key(mask)<<32)|unsigned(r);auto[it,fresh]=reps.emplace(K,l);if(!fresh){base.add(l,it->second);return;}
 // Stabilizer of canonical right state, independent of its singleton order.
 for(int i=len;i+1<q;i++)if(BB[i]==BB[i+1])base.add(l,sp.sw[i][l]);
 if(len<=1){base.add(l,r);return;}
 bm[mask].push_back(b.size());b.push_back({l,r,mask,len});}
 void addmask(Rel&R,unsigned mask,const vector<int>&order)const{if(bm[mask].empty())return;vector<int>s;for(int i:order)if(mask>>i&1)s.push_back(__builtin_popcount(mask&((1u<<i)-1)));for(int j:bm[mask]){auto z=b[j];R.add(z.left,sp.id(sp.counts[z.right],s));}}
 // Exhaust all right ordinary orders by prefixes, prune only on symmetry.
 long long leaves=0,pruned=0;
 void dfs(Rel R, unsigned mask, vector<int>&ord,bool prune=true){if(prune&&R.symmetric()){pruned++;return;}if(mask==((1u<<ru.size())-1)){leaves++;return;}for(int j=0;j<(int)ru.size();j++)if(!(mask>>j&1)){unsigned bit=1u<<j,m=mask|bit;Rel S=R;ord.push_back(j);for(unsigned sub=mask;;sub=(sub-1)&mask){addmask(S,sub|bit,ord);if(!sub)break;}dfs(move(S),m,ord,prune);ord.pop_back();}}
};
vector<vector<P>> profiles(){vector<vector<P>> out;vector<P> types={{1,0},{0,2},{1,2},{2,0},{2,3}};set<vector<P>> all;for(auto[a,b]:types){vector<int>p(4,1);p[a]+=2;p[b]++;vector<P>r={{p[0],1},{p[1],2},{2,1}};for(int j:{2,3})if(p[j]>1)r.push_back({p[j],1});r.push_back({1,1});r.push_back({1,1});for(int i=0;i<(int)r.size();i++)for(int j=0;j<(int)r.size();j++){if(i==j&&r[i].second<2)continue;auto v=r;v[i].second+=2;v[j].second++;v.erase(remove(v.begin(),v.end(),P(1,1)),v.end());sort(v.begin(),v.end());all.insert(v);}}return {all.begin(),all.end()};}
vector<vector<int>> leftorders(const vector<P>&v){vector<int>L;for(int i=0;i<(int)v.size();i++)if(v[i].first==1)L.push_back(i);vector<vector<int>>out;do{bool ok=true;map<P,int>prev;for(int i:L){if(prev.count(v[i])&&prev[v[i]]>i){ok=false;break;}prev[v[i]]=i;}if(ok)out.push_back(L);}while(next_permutation(L.begin(),L.end()));return out;}
// A nonpruned full right order would be a counterexample to this certificate.
struct Case { int n,q,left,pruned; };
int main(){
 vector<Case> cases={{11,3,109,235},{11,4,109,853},{11,5,109,3666},
 {12,3,173,463},{12,4,173,1832},{12,5,173,6073},
 {13,3,258,920},{13,4,258,3147},{13,5,258,15467},{13,6,258,53483}};
 auto vs=profiles();assert(vs.size()==21);assert(vs.back()==(vector<P>{{2,2},{2,3},{3,2}}));
 long long totalLeft=0,totalPruned=0;
 for(auto C:cases){Space S(C.n,C.q);long long left=0,pruned=0;
  for(int z=0;z<20;z++){
   auto v=vs[z];int W=0,V=0;for(auto[a,b]:v){W+=a;V+=b;}assert(W==V&&W<=C.n);
   for(int i=W;i<C.n;i++)v.push_back({1,1});
   auto os=leftorders(v);left+=os.size();
   for(auto&lo:os){ProfileData d(S,v,lo);vector<int>o;d.dfs(d.base,0,o);assert(d.leaves==0);pruned+=d.pruned;}
  }
  assert(left==C.left&&pruned==C.pruned);totalLeft+=left;totalPruned+=pruned;
  cout<<C.n<<" "<<C.q<<" states "<<S.N<<" normalized left orders "<<left<<" pruned prefixes "<<pruned<<" nonsymmetric leaves 0 PASS"<<endl;
 }
 assert(totalLeft==1878&&totalPruned==86139);
 cout<<"TOTAL "<<totalLeft<<" normalized left orders "<<totalPruned<<" pruned prefixes PASS"<<endl;
}
