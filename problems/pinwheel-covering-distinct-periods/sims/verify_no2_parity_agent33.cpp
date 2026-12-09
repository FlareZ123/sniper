#ifdef NDEBUG
#error Assertions must remain enabled
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <tuple>
#include <unordered_map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U=__uint128_t;
using I=__int128_t;
using ll=long long;
constexpr int P=40, N=21;
using A=array<unsigned char,P+1>;
struct Hash { size_t operator()(U k)const {uint64_t a=k,b=k>>64;return a^(b*0x9e3779b97f4a7c15ULL+(a<<6)+(a>>2));}};
ll L; ll Tceil[N+1],Jceil[N+1],ord[P+1],mod[P+1],evenmod[P+1];
int cap,base;ll target;
ll cnt=0,pruned=0,cover_tests=0,split_tests=0,forced=0,failures=0;
unordered_map<U,bool,Hash> memo,smemo;
vector<A> failed;
int count_agents(const A&a){int n=0;for(int p=1;p<=P;p++)n+=a[p];return n;}
ll density(const A&a){ll d=0;for(int p=1;p<=P;p++)d+=a[p]*ord[p];return d;}
U key(const A&a){U k=0;int n=0;for(int p=1;p<=P;p++)for(int x=0;x<a[p];x++){k=(k<<6)|p;n++;}assert(n<=N);return k;}
vector<int> plist(const A&a){vector<int> v;for(int p=1;p<=P;p++)for(int x=0;x<a[p];x++)v.push_back(p);return v;}
void print(const A&a){for(int p=1;p<=P;p++)if(a[p])cout<<p<<":"<<(int)a[p]<<" ";}
using Pattern=vector<pair<int,int>>;
const vector<pair<Pattern,string>> holes={
 {{{2,1},{3,1}},"RABA"},{{{3,2},{4,1}},"RAABAA"},{{{3,1},{5,3}},"RBABBAB"},{{{4,1},{7,5}},"RBABBBABB"},{{{5,2},{7,4}},"RBABABBAB"},{{{3,1},{4,2},{5,1}},"RABBCABBAC"},{{{3,2},{4,1},{7,1}},"RAABAACAABAA"},{{{3,1},{5,3},{7,1}},"RABBABCBABBAB"},{{{2,1},{3,1},{5,1}},"RABACABA"},{{{2,1},{3,1},{5,1},{9,1}},"RABACABADABACABA"}};
const vector<pair<Pattern,string>> full={
 {{{3,1},{4,1},{5,2},{7,1}},"BDCABCAC"},{{{3,1},{4,1},{5,2},{8,1}},"BDCABCAC"},{{{3,1},{5,1},{8,4},{10,1}},"CCBACCABDA"},{{{3,1},{4,1},{5,1},{7,2},{21,2}},"DACBADEABCADBACDAB"},{{{3,1},{4,1},{5,2},{9,1},{15,1}},"EABCACBADCABCACBAD"},{{{3,1},{4,1},{5,2},{14,2},{21,1}},"DBACCABDCABCACBAECABCA"},{{{3,1},{5,1},{8,4},{11,1},{20,1}},"BCACCABCADCABCACCABEADCABCACCABCADCABCAECABCADCABCACCABCADCABEACCABCADCABCACCABCADEA"},{{{4,1},{5,1},{7,4},{10,1},{20,1}},"CACCBADECABCCACBDCACB"}};
void check_word(const Pattern&pat,const string&w,int nh){assert(count(w.begin(),w.end(),'R')==nh);for(char c:w)assert(c=='R'||(c>='A'&&c<'A'+(int)pat.size()));for(int j=0;j<(int)pat.size();j++){auto[p,x]=pat[j];for(int i=0;i<(int)w.size();i++){int c=0;for(int b=0;b<p;b++)c+=w[(i+b)%w.size()]=='A'+j;assert(c<=x);}}}
bool fit(const A&a,const Pattern&pat){for(auto[p,x]:pat)if(a[p]<x)return false;return true;}
bool dominates(const A&a,const Pattern&pat){int p=1,r=a[1];for(auto[q,x]:pat)for(int j=0;j<x;j++){while(p<=P&&!r){p++;if(p<=P)r=a[p];}if(p>q)return false;r--;}return true;}
void init(){L=1;for(int p=1;p<=P;p++)L=lcm(L,(ll)p);assert(L==5342931457063200LL);for(int p=1;p<=P;p++){ord[p]=L/p;mod[p]=L/(p-(p>base));evenmod[p]=(p>base&&p<=P/2)?2*(L/(2*p-1)):ord[p];}for(auto [pat,w]:holes)check_word(pat,w,1);for(auto[pat,w]:full)check_word(pat,w,0);
 for(int k=1;k<=N;k++){cpp_int n=0,d=1;auto add=[&](ll a,ll b){n=n*b+a*d;d*=b;};if(k<=2)add(1,1);else{for(int j=0;j<=k-2;j++)add(1,(1LL<<j)+1);add(1,1LL<<(k-1));}Tceil[k]=((n*L+d-1)/d).convert_to<ll>();n=0;d=1;
 if(k<=2)add(1,1);else if(k<=7){add(2,3);for(int j=0;j<=k-3;j++)add(1,3*(1LL<<j)+1);add(1,3*(1LL<<(k-2)));}else{Jceil[k]=Tceil[k];continue;}
 Jceil[k]=min(Tceil[k],((n*L+d-1)/d).convert_to<ll>());}
}
bool foldable(const A&a,bool usememo=true){
 int n=0,mp=0,dyad=0,nt=0;ll d=0;array<ll,N> ds{},js{};int nj=0;
 for(int p=1;p<=P;p++)if(a[p]){if(a[p]>=p)return true;n+=a[p];mp=p;ll z=a[p]*ord[p];d+=z;ds[nt++]=z;if(p>=3)js[nj++]=z;int q=1;while(q<p)q*=2;dyad+=a[p]*(64/q);}
 if(n>=mp&&mp)return true;if(d<L)return false;if(dyad>=64||nt<=2)return true;
 sort(ds.begin(),ds.begin()+nt,greater<ll>());ll s=0;for(int j=0;j<nt;j++){s+=ds[j];if(s>=Tceil[j+1])return true;}
 sort(js.begin(),js.begin()+nj,greater<ll>());s=0;for(int j=0;j<nj;j++){s+=js[j];if(s>=Jceil[j+1])return true;}
 for(auto&[pat,w]:full)if(dominates(a,pat))return true;
 U k=key(a);if(usememo){auto it=memo.find(k);if(it!=memo.end())return it->second;}
 auto done=[&](bool v){if(usememo&&memo.size()<1500000)memo.emplace(k,v);return v;};
 for(int p=1;p<=P;p++)if(a[p]){A b{};int u=p-a[p];for(int q=1;q<=P;q++)if(q!=p&&a[q])b[(q*u+p-1)/p]+=a[q];if(foldable(b))return done(true);}
 for(auto&[pat,w]:holes)if(fit(a,pat)){A c=a,b{};for(auto[p,x]:pat)c[p]=0;int h=w.size();for(int p=1;p<=P;p++)if(c[p])b[(p+h-1)/h]+=c[p];if(foldable(b))return done(true);}
 return done(false);
}
using State=array<unsigned char,N>;
U pack(const State&s,int n){U k=0;for(int i=0;i<n;i++)k=(k<<6)|s[i];return k;}
uint64_t rng=123456789;uint64_t nextr(){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return rng;}
struct CycleFinder{
 vector<int> p,begin,end,word;int n;unordered_map<U,int,Hash> seen;int nodes=0,limit=0;
 CycleFinder(const A&a):p(plist(a)),n(p.size()){assert(n<=N);for(int i=0;i<n;){int j=i+1;while(j<n&&p[j]==p[i])j++;begin.push_back(i);end.push_back(j);i=j;}}
 State step(State s,int t){int b=begin[t],e=end[t];assert(s[b]==0);for(int i=0;i<n;i++)if(s[i])s[i]--;for(int i=b;i<e-1;i++)s[i]=s[i+1];s[e-1]=p[b]-1;return s;}
 bool validate(const vector<int>&w){if(w.empty())return false;for(int q=0;q<(int)begin.size();q++){int a=p[begin[q]],x=end[q]-begin[q],h=w.size();for(int i=0;i<h;i++){int c=0;for(int j=0;j<a;j++)c+=w[(i+j)%h]==q;if(c>x)return false;}}return true;}
 unsigned allowed(const State&s){const int H=100;int ev[H+1]={};for(int i=0;i<n;i++)for(int j=max(0,(int)s[i]-1)+1;j<=H;j+=p[i])ev[j]++;int c=0;unsigned mask=(1u<<begin.size())-1;for(int h=1;h<=H;h++){c+=ev[h];if(c<h)return 0;if(c==h)for(int t=0;t<(int)begin.size();t++)if(h%p[begin[t]])mask&=~(1u<<t);}return mask;}
 bool greedy(int pol){State s{};seen.clear();word.clear();for(int j=0;j<2000;j++){U k=pack(s,n);auto[it,fresh]=seen.emplace(k,j);if(!fresh){word.erase(word.begin(),word.begin()+it->second);assert(validate(word));return true;}int t=-1;ll best=-1000000000;unsigned mask=allowed(s);for(int q=0;q<(int)begin.size();q++)if((mask>>q&1u)&&s[begin[q]]==0){int a=p[begin[q]],av=0,x=end[q]-begin[q];for(int i=begin[q];i<end[q];i++)av+=s[i]==0;ll z;switch(pol){case 0:z=-a;break;case 1:z=a;break;case 2:z=100*av/x;break;case 3:z=100*av/x-a;break;case 4:z=100*av/x+a;break;case 5:z=100*av/a;break;case 6:z=100*av/a+a;break;case 7:z=100*av/a-a;break;default:z=(ll)(nextr()%1000)+(pol%5-2)*a*20+100*av/x;}if(t<0||z>best)t=q,best=z;}if(t<0)return false;word.push_back(t);s=step(s,t);}return false;}
 bool search(State s,int dep){if(++nodes>limit||dep>2500)return false;U k=pack(s,n);auto[it,fresh]=seen.emplace(k,dep);if(!fresh){if(it->second<0)return false;word.erase(word.begin(),word.begin()+it->second);assert(validate(word));return true;}vector<pair<int,int>>ch;unsigned mask=allowed(s);for(int q=0;q<(int)begin.size();q++)if((mask>>q&1u)&&s[begin[q]]==0){int a=p[begin[q]],x=end[q]-begin[q],av=0;for(int i=begin[q];i<end[q];i++)av+=s[i]==0;ch.push_back({100*av/x-a,q});}sort(ch.rbegin(),ch.rend());for(auto[z,t]:ch){word.push_back(t);if(search(step(s,t),dep+1))return true;word.pop_back();if(nodes>limit)break;}seen[k]=-1;return false;}
 bool solve(int lim){for(int i=0;i<32;i++)if(greedy(i))return true;seen.clear();word.clear();nodes=0;limit=lim;return search(State{},0);}
};
int calls,call_limit,cycle_lim;
bool strong(const A&a);
bool partition(A&b,A&c,int p,ll db,ll dc,int m){if(calls>call_limit||dc<(m-1)*L)return false;if(db>=L&&strong(b)){if(m==2){if(strong(c))return true;}else{A d{};if(partition(d,c,1,0,dc,m-1))return true;}}for(int q=p;q<=P;q++)if(c[q]){c[q]--;b[q]++;bool ok=partition(b,c,q,db+ord[q],dc-ord[q],m);b[q]--;c[q]++;if(ok)return true;}return false;}
bool strong(const A&a){if(++calls>call_limit)return false;if(foldable(a))return true;ll d=density(a);if(d<L)return false;U k=key(a);auto it=smemo.find(k);if(it!=smemo.end())return it->second;auto done=[&](bool v){if(v&&smemo.size()<1000000)smemo.emplace(k,v);return v;};int n=count_agents(a),mp=0;for(int p=1;p<=P;p++)if(a[p])mp=p;if(n>=mp)return done(true);
 // Try easy lane partitions and pair merges. All results are sufficient.
 for(int m=2;m<=min(n,mp);m++){A b{};for(int p=1;p<=P;p++)if(a[p])b[(p+m-1)/m]+=a[p];ll db=density(b);if(db<m*L)continue;A c{};if(partition(c,b,1,0,db,m))return done(true);if(calls>call_limit)return false;}
 vector<tuple<ll,int,int>> pairs;for(int q=P;q>=2;q--)if(a[q])for(int p=q;p>=1;p--)if(a[p]>(p==q)){int r=min(p,(q+1)/2);ll dd=d-ord[p]-ord[q]+ord[r];if(dd>=L)pairs.push_back({dd,p,q});}sort(pairs.rbegin(),pairs.rend());for(auto[dd,p,q]:pairs){int r=min(p,(q+1)/2);A b=a;b[p]--;b[q]--;b[r]++;if(strong(b))return done(true);if(calls>call_limit)return false;}
 CycleFinder cf(a);return done(cf.solve(cycle_lim));}
bool positive(const A&a,int lim=20000){if(foldable(a))return true;if(density(a)<L)return false;U k=key(a);if(smemo.count(k))return true;CycleFinder cf(a);if(cf.solve(lim)){smemo[k]=true;return true;}calls=0;call_limit=2000;cycle_lim=500;return strong(a);}
ll weight(int p,uint64_t mark,uint64_t even){return (mark>>p&1)?ord[p]:(even>>p&1)?evenmod[p]:mod[p];}
void dfs(A&a,int last,ll d,ll w,int n,uint64_t mark,uint64_t even){cnt++;if(cnt%1000000==0)cerr<<"visited "<<cnt<<" pruned "<<pruned<<" tests "<<cover_tests<<" split "<<split_tests<<" forced "<<forced<<" failures "<<failures<<endl;if(n>=cap){pruned++;return;}if(d>=L&&foldable(a,false)){pruned++;return;}
 if(w>=target){cover_tests++;if(positive(a)){pruned++;return;}
  for(int p=base+1;p<=cap;p++)if(a[p]&&!(mark>>p&1)){A b=a;b[p]--;b[2*p]+=2;split_tests++;if(positive(b,50000)){w-=a[p]*(weight(p,mark,even)-ord[p]);mark|=1ULL<<p;forced++;if(w<target)break;}else if(!(even>>p&1)){b[2*p]-=2;b[2*p-1]+=2;split_tests++;if(positive(b,100000)){even|=1ULL<<p;w-=a[p]*(mod[p]-evenmod[p]);forced++;if(w<target)break;}}}
  if(w>=target){failures++;failed.push_back(a);cout<<"FAIL ";print(a);cout<<" weight "<<w<<" mark "<<mark<<" even "<<even<<endl;return;}
 }
 for(int p=last;p<=cap;p++){if(p==3&&a[p])continue;++a[p];dfs(a,p,d+ord[p],w+weight(p,mark,even),n+1,mark,even);--a[p];}
}
int main(int argc,char**argv){assert(argc==5);base=stoi(argv[1]);cap=stoi(argv[2]);ll num=stoll(argv[3]),den=stoll(argv[4]);assert(base==10&&cap>=11&&cap<=20);init();target=((I)L*num+den-1)/den;cout<<"BASE "<<base<<" CAP "<<cap<<" TARGET "<<num<<"/"<<den<<" = "<<target<<"/"<<L<<endl;A a{};dfs(a,3,0,0,0,0,0);cout<<"END visited "<<cnt<<" pruned "<<pruned<<" cover_tests "<<cover_tests<<" split_tests "<<split_tests<<" forced "<<forced<<" failures "<<failures<<endl;return failures?1:0;}
