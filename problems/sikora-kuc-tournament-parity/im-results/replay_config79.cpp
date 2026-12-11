// Exact, standalone replay for carousel exterior-margin exclusions.
// g++ -O3 -std=c++17 replay79.cpp -o replay79 && ./replay79 13 certificate.txt
// Do not compile with -DNDEBUG. No floating point, LP solver or cached search data.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
#include <unordered_set>
using namespace std;
using I=int64_t; using Mask=uint32_t;
const int N=20, R=7;
int m; Mask full; vector<int> cls; vector<Mask> pats; vector<bool> ban;
int pop(Mask x){return __builtin_popcount(x);}
int first(Mask x){assert(x);return __builtin_ctz(x);}
int signat(Mask x,int i){return (x>>i&1)?1:-1;}
int arc(int i,int j){return i==j?0:((i+j)%2?-1:1)*(i<j?1:-1);}
int margin(Mask x){return 2*pop(x&full)-m;}
Mask parse(const string&w,int n){if((int)w.size()!=n)throw runtime_error("row length");Mask p=0;for(int i=0;i<n;i++){if(w[i]=='+')p|=1u<<i;else if(w[i]!='-')throw runtime_error("row char");}return p;}
string word(Mask p,int n){string s;for(int i=0;i<n;i++)s+=signat(p,i)>0?'+':'-';return s;}
Mask canonical(Mask p){if(margin(p)<0){Mask q=0;for(int i=0;i<m;i++)if(!(p>>i&1))q|=1u<<(m-1-i);p=q;}Mask q=p;for(int j=1;j<m;j++){p=(p>>1)|((p&1)<<(m-1));q=min(q,p);}return q;}
void setup(int M){assert(M>=5&&M<=15&&M%2);m=M;full=(1u<<m)-1;cls.assign(1u<<m,-1);pats.clear();for(Mask p=0;p<=full;p++)if(3<=margin(p)&&margin(p)<m&&p==canonical(p)){cls[p]=pats.size();pats.push_back(p);}for(Mask p=0;p<=full;p++)cls[p]=cls[canonical(p)];ban.assign(pats.size(),false);}
struct Host{int n;int a[N][N]{};Mask rows[N]{};Host(int n):n(n){assert(n<=N);for(int i=0;i<m;i++)for(int j=0;j<m;j++)set(i,j,arc(i,j));}void set(int i,int j,int x){a[i][j]=x;if(x>0)rows[i]|=1u<<j;else rows[i]&=~(1u<<j);}void row(int i,Mask p){assert(i>=m&&i<n&&p<(1u<<i));for(int j=0;j<i;j++){set(i,j,signat(p,j));set(j,i,-signat(p,j));}}};
struct Supp{Mask mask=0;array<I,N>w{};};
I payoff(const Host&h,const Supp&s,int x){I sum=0;for(Mask t=s.mask;t;t&=t-1){int i=first(t);sum+=h.a[x][i]*s.w[i];}return sum;}
I rowpay(Mask z,const Supp&s){I sum=0;for(Mask t=s.mask;t;t&=t-1){int i=first(t);sum+=signat(z,i)*s.w[i];}return sum;}
bool positive(const Host&h,const Supp&p){if(!p.mask||p.mask>=(1u<<h.n)||pop(p.mask)%2==0)return false;for(Mask t=p.mask;t;t&=t-1){int i=first(t);if(p.w[i]<=0||payoff(h,p,i)!=0)return false;}return true;}
vector<int> carousel(const Host&h,Mask s){vector<int> r;int u=first(s);Mask left=s;r.push_back(u);left^=1u<<u;while(left){Mask cand=left&~h.rows[u];int v=-1;while(cand){int j=first(cand);cand&=cand-1;Mask others=s&~((1u<<u)|(1u<<j));if(((h.rows[u]^h.rows[j])&others)==others){if(v>=0)return {};v=j;}}if(v<0)return {};r.push_back(v);left^=1u<<v;u=v;}for(int i=0;i<(int)r.size();i++)for(int j=i+1;j<(int)r.size();j++)if(h.a[r[i]][r[j]]!=arc(i,j))return {};return r;}
bool cone(const Host&h,Mask s){for(int i=0;i<h.n;i++)if(s>>i&1)for(int j=i+1;j<h.n;j++)if(s>>j&1)for(int k=j+1;k<h.n;k++)if((s>>k&1)&&h.a[i][j]==h.a[j][k]&&h.a[j][k]==h.a[k][i]){Mask t=(1u<<i)|(1u<<j)|(1u<<k),ext=s^t;while(ext){int u=first(ext);ext&=ext-1;Mask f=h.rows[u]&t;if(f==0||f==t)return true;}}return false;}
bool rowBanned(const Host&h,const vector<int>&r,int x){Mask p=0;for(int j=0;j<m;j++)if(h.a[x][r[j]]>0)p|=1u<<j;int c=cls[p];return c>=0&&ban[c];}
// A learned base is an already proved forbidden induced configuration around
// an actual m-carousel. Store all cyclic rotations, global reversals and
// permutations of its extra vertices, as raw packed row keys.
array<unordered_set<uint64_t>,5> learned;
uint64_t generation=0;
uint64_t configKey(const Host&h,const vector<int>&r,const vector<int>&ext,int rot=0,bool rev=false){uint64_t v=0;int off=0,sg=rev?-1:1;for(int a=0;a<(int)ext.size();a++){for(int j=0;j<m;j++){int k=(rot+(rev?m-j:j))%m;if(sg*h.a[ext[a]][r[k]]>0)v|=1ull<<(off+j);}for(int j=0;j<a;j++)if(sg*h.a[ext[a]][ext[j]]>0)v|=1ull<<(off+m+j);off+=m+a;}assert(off<=64);return v;}
void learnBase(const Host&h){int k=h.n-m;if(k<2||k>4||k*m+k*(k-1)/2>64)return;vector<int> r(m),ext(k);iota(r.begin(),r.end(),0);iota(ext.begin(),ext.end(),m);bool change=false;do{for(int j=0;j<m;j++)for(bool rev:{false,true})change|=learned[k].insert(configKey(h,r,ext,j,rev)).second;}while(next_permutation(ext.begin(),ext.end()));if(change)generation++;}
bool forbiddenConfig(const Host&h,const vector<int>&r,Mask s){vector<int> ext;for(int x=0;x<h.n;x++)if(!(s>>x&1)){if(rowBanned(h,r,x))return true;ext.push_back(x);}int k=ext.size();for(int b=1;b<(1<<k);b++){int t=pop(b);if(t<2||t>4||learned[t].empty())continue;vector<int> sub;for(int a=0;a<k;a++)if(b>>a&1)sub.push_back(ext[a]);if(learned[t].count(configKey(h,r,sub)))return true;}return false;}
bool forbiddenSupp(const Host&h,const Supp&s){if(!s.mask)return false;assert(pop(s.mask)==m&&positive(h,s));I a=s.w[first(s.mask)];for(Mask t=s.mask;t;t&=t-1)if(s.w[first(t)]!=a)return true;auto r=carousel(h,s.mask);if(r.empty())return cone(h,s.mask);return forbiddenConfig(h,r,s.mask);}
// Signed even transitive block J: J_ij=+1 above its diagonal.
// Solve J z=b by adjacent row differences and the first row.
array<I,N> inverseJ(const array<I,N>&b,int l){array<I,N> z{};if(!l)return z;I t=0;for(int i=1;i<l;i++){z[i]=-z[i-1]+b[i-1]-b[i];t+=z[i];}t-=b[0];for(int i=0;i<l;i++)z[i]+=i%2?-t:t;return z;}
I pf(const array<array<I,R>,R>&d,Mask mask){if(!mask)return 1;assert(pop(mask)%2==0);int i=first(mask);mask^=1u<<i;I v=0;int s=1;for(Mask t=mask;t;t&=t-1){int j=first(t);v+=s*d[i][j]*pf(d,mask^(1u<<j));s=-s;}return v;}
// A plan handles a fixed odd support that includes the next (last) vertex.
// Peel off an even signed-transitive block of original carousel vertices.
// The remaining Schur complement has odd order r. Its Pfaffian cofactors
// give the kernel; only the last column depends on the new row.
struct Plan{Mask mask;int l=0,r=0;array<int,N> old{},c{};array<int,R> rem{};array<array<I,N>,R> inv{};array<array<I,R>,R> co{};I last=1;
 Plan(const Host&h,Mask s):mask(s){assert(pop(s)%2&&s&(1u<<(h.n-1)));int nold=pop(s&full);l=nold-(nold%2);int k=0;for(int i=0;i<h.n;i++)if(s>>i&1){if(k<l){assert(i<m);old[k]=i;c[k]=i%2?-1:1;k++;}else rem[r++]=i;}assert(r%2&&r<=R&&rem[r-1]==h.n-1);array<array<I,R>,R>d{};array<array<I,N>,R>b{};for(int a=0;a<r-1;a++){for(int i=0;i<l;i++)b[a][i]=h.a[rem[a]][old[i]]*c[i];inv[a]=inverseJ(b[a],l);}for(int a=0;a<r-1;a++)for(int b1=a+1;b1<r-1;b1++){I v=h.a[rem[a]][rem[b1]];for(int i=0;i<l;i++)v+=b[a][i]*inv[b1][i];d[a][b1]=v;d[b1][a]=-v;}
  Mask f=(1u<<(r-1))-1;last=pf(d,f);assert(last);int sg=last>0?1:-1;last*=sg;for(int a=0;a<r-1;a++)for(int j=0;j<r-1;j++)if(a!=j){int k=j-(j>a);co[a][j]=sg*((a+k)%2?-1:1)*pf(d,f^((1u<<a)|(1u<<j)));}}
 Supp locate(Mask z) const{array<I,N>b{};for(int i=0;i<l;i++)b[i]=signat(z,old[i])*c[i];array<I,R> col{},t{};for(int a=0;a<r-1;a++){I v=-signat(z,rem[a]);for(int i=0;i<l;i++)v-=b[i]*inv[a][i];col[a]=v;}for(int a=0;a<r-1;a++){I v=0;for(int j=0;j<r-1;j++)v+=co[a][j]*col[j];if(v<=0)return {};t[a]=v;}t[r-1]=last;auto iz=inverseJ(b,l);Supp s;s.mask=mask;for(int i=0;i<l;i++){I v=t[r-1]*iz[i];for(int a=0;a<r-1;a++)v+=t[a]*inv[a][i];v*=c[i];if(v<=0)return {};s.w[old[i]]=v;}for(int a=0;a<r;a++)s.w[rem[a]]=t[a];return s;}
};
struct Classifier{Host h;int x;vector<pair<vector<int>,Mask>> oldCarousels;vector<Plan> plans;uint64_t tests=0;Classifier(const Host&b):h(b.n+1),x(b.n){for(int i=m;i<b.n;i++)h.row(i,b.rows[i]&((1u<<i)-1));Mask U=(1u<<b.n)-1;for(Mask s=1;s<=U;s++){int k=pop(s);if(k==m){auto r=carousel(b,s);if(!r.empty())oldCarousels.push_back({r,s});}if(k==m-1)plans.emplace_back(h,s|(1u<<x));}}bool fast(Mask z){h.row(x,z);for(auto&c:oldCarousels)if(forbiddenConfig(h,c.first,c.second))return true;return false;}bool forbidden(Mask z){tests++;if(fast(z))return true;for(auto&p:plans)if(forbiddenSupp(h,p.locate(z)))return true;return false;}};
struct Term{int ori;I coef;Supp s;};
I rhs(const Host&h,const Term&t){assert(t.coef>0&&t.coef<=1000000000&&abs(t.ori)==1&&pop(t.s.mask)<m&&positive(h,t.s));int c=0;for(int x=0;x<h.n;x++)if(!(t.s.mask>>x&1)){I v=payoff(h,t.s,x);assert(v);if((v>0?1:-1)==t.ori)c++;}return t.coef*(h.n-m+1-2*c);}
I score(Mask z,const vector<Term>&ts){I v=0;for(auto&t:ts){I s=rowpay(z,t.s);assert(s);v+=t.coef*t.ori*(s>0?1:-1);}return v;}
vector<Term> baseTerms(const Host&b,Mask p,int k){assert(b.n==m+1&&k>=0&&k<m);Supp P,Q;int h=0;for(int i=0;i<m;i++)h=max(0,h-signat(p,i));int start=h;for(int i=0;i<m;i++){int j=max(0,h-signat(p,i));P.w[i]=h+j;if(P.w[i])P.mask|=1u<<i;h=j;}assert(h==start);P.w[m]=1;P.mask|=1u<<m;Q.mask=full^((1u<<k)|(1u<<((k+1)%m)));for(int i=0;i<m;i++)if(Q.mask>>i&1)Q.w[i]=1;return {{1,1,P},{-1,1,Q}};}
struct Node{vector<Term> terms;map<Mask,Node> children;};
uint64_t nodes=0,rowsTested=0,forbids=0;int maxDepth=0;
void replay(const Host&b,const Node&node){nodes++;maxDepth=max(maxDepth,b.n-m);I r=0;for(auto&t:node.terms)r+=rhs(b,t);assert(r>0);Classifier f(b);for(Mask z=0;z<(1u<<b.n);z++)if(score(z,node.terms)>0){rowsTested++;auto it=node.children.find(z);if(f.forbidden(z)){forbids++;if(it!=node.children.end()){Host b1(b.n+1);for(int i=m;i<b.n;i++)b1.row(i,b.rows[i]&((1u<<i)-1));b1.row(b.n,z);learnBase(b1);}continue;}if(it==node.children.end()){cerr<<"Missing child depth="<<b.n-m<<" row="<<word(z,b.n)<<"\n";throw runtime_error("unexcluded row");}Host b1(b.n+1);for(int i=m;i<b.n;i++)b1.row(i,b.rows[i]&((1u<<i)-1));b1.row(b.n,z);replay(b1,it->second);learnBase(b1);}}
Supp readSupp(istream&in,int n){Supp s;in>>s.mask;assert(in&&s.mask>0&&s.mask<(1u<<n));for(Mask t=s.mask;t;t&=t-1){I w;in>>w;assert(in&&w>0&&w<=1000000000);s.w[first(t)]=w;}return s;}
vector<Term> readTerms(istream&in,int n){int ct;in>>ct;assert(in&&ct>0&&ct<=100);vector<Term> ts;for(int i=0;i<ct;i++){int ori;I coef;in>>ori>>coef;assert(in&&abs(ori)==1&&coef>0&&coef<=1000000000);ts.push_back({ori,coef,readSupp(in,n)});}return ts;}
// Compact proof records omit kernel weights: solve the selected odd support
// by the exact Pfaffian locator, then independently check every row equation.
Supp locateInside(const Host&h,Mask s){if(!(s&~full)){Supp out;out.mask=s;for(int i=0;i<m;i++)if(s>>i&1)out.w[i]=1;return out;}int x=31-__builtin_clz(s);Host h0=h;h0.n=x+1;Plan p(h0,s);return p.locate(h.rows[x]&((1u<<x)-1));}
vector<Term> readCompactTerms(istream&in,const Host&h){int ct;in>>ct;assert(in&&ct>0&&ct<=100);vector<Term>ts;for(int i=0;i<ct;i++){int ori;I coef;Mask mask;in>>ori>>coef>>mask;assert(in&&abs(ori)==1&&coef>0&&coef<=1000000000&&mask&&mask<(1u<<h.n)&&pop(mask)%2&&pop(mask)<m);Supp s=locateInside(h,mask);assert(s.mask==mask&&positive(h,s));ts.push_back({ori,coef,s});}return ts;}
int main(int argc,char**argv){assert(argc==3);setup(atoi(argv[1]));ifstream in(argv[2]);assert(in);string line;Node root;vector<Mask> path;bool pending=false;int count=0,xcount=0;auto finish=[&](){if(!pending)return;Host b(m+path.size());for(int j=0;j<(int)path.size();j++)b.row(m+j,path[j]);replay(b,root);if(path.size()==1){int c=cls[path[0]];assert(c>=0&&!ban[c]);ban[c]=true;generation++;count++;cout<<"BAN "<<count<<"/"<<pats.size()<<" "<<word(path[0],m)<<" nodes="<<nodes<<" nextrows="<<rowsTested<<" direct="<<forbids<<"\n";}else{learnBase(b);xcount++;cout<<"LEARN "<<xcount<<" depth="<<path.size()<<" nodes="<<nodes<<"\n";}pending=false;};while(getline(in,line)){if(line.empty()||line[0]=='#')continue;istringstream s(line);char type;string w;s>>type>>w;assert(s);if(type=='B'||type=='G'||type=='X'||type=='b'||type=='g'||type=='x'){finish();pending=true;root={};path.clear();if(type=='X'||type=='x'){int d=stoi(w);assert(d>=2&&d<=4);for(int j=0;j<d;j++){s>>w;assert(s);path.push_back(type=='x'?stoul(w):parse(w,m+j));}if(type=='x'){Host h(m+d);for(int j=0;j<d;j++)h.row(m+j,path[j]);root.terms=readCompactTerms(s,h);}else root.terms=readTerms(s,m+d);}else{path.push_back((type=='b'||type=='g')?stoul(w):parse(w,m));if(type=='B'||type=='b'){int k;s>>k;assert(s);Host b(m+1);b.row(m,path[0]);root.terms=baseTerms(b,path[0],k);}else if(type=='g'){Host h(m+1);h.row(m,path[0]);root.terms=readCompactTerms(s,h);}else root.terms=readTerms(s,m+1);}}else if(type=='W'){assert(pending);int d=stoi(w);assert(d>=(int)path.size()&&d<=3);Node* parent=&root;for(int j=1;j<=d;j++){s>>w;assert(s);Mask q=parse(w,m+j);if(j<(int)path.size())assert(q==path[j]);else parent=&parent->children[q];}assert(parent->terms.empty());parent->terms=readTerms(s,m+1+d);}else throw runtime_error("bad line type");string extra;assert(!(s>>extra));}finish();cout<<"PASS m="<<m<<" banned="<<count<<"/"<<pats.size()<<" learned_roots="<<xcount<<" nodes="<<nodes<<" nextrows="<<rowsTested<<" direct="<<forbids<<" max_depth="<<maxDepth;for(int k=2;k<=4;k++)cout<<" learned"<<k<<"="<<learned[k].size();cout<<"\n";}
