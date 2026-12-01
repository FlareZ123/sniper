// Universal compressed-state integer certificate for every even rail count r>=10.
// g++ -O3 -std=c++17 even-rail-universal-agent9.cpp -o cert && ./cert
// See ../im-results/even-rail-universal-agent9.md for the contraction lemma.
#ifdef NDEBUG
#error Assertions must be enabled for this certificate.
#endif
#include <bits/stdc++.h>
using namespace std;
using Mask=__uint128_t;
using S=string; // five bytes per rail: U mate, X mask, P mate, Q mate, capped X count
int nrail(const S&s){assert(s.size()%5==0);return s.size()/5;}
int at(const S&s,int b,int j){return (unsigned char)s[5*b+j];}
void setv(S&s,int b,int j,int v){assert(v>=0&&v<256);s[5*b+j]=char(v);}
Mask bit(int i){return Mask(1)<<i;}
int test(Mask x,int i){return (x>>i)&1;}
int pop(Mask x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
Mask all(int n){assert(n<128);return bit(n)-1;}
int mod(int a,int n){return (a%n+n)%n;}
void validate(const S&s){int n=nrail(s);assert(n>=2&&n%2==0&&n<128);vector<int>lc(2*n),seen(n);for(int b=0;b<n;b++)if(int v=at(s,b,0)){assert(v<=n&&!lc[b]&&!lc[n+v-1]);lc[b]=lc[n+v-1]=1;}for(int b=0;b<n;b++){int x=at(s,b,1);assert(x<4);for(int k=0;k<2;k++)if(x>>k&1){assert(!lc[k*n+b]);lc[k*n+b]=2;}}for(int j:{2,3}){fill(seen.begin(),seen.end(),0);int color=j==2?0:2;for(int b=0;b<n;b++)if(int v=at(s,b,j)){assert(v<=n&&lc[n+b]==color&&lc[v-1]==color&&!seen[v-1]);seen[v-1]=1;}}for(int b=0;b<n;b++){assert(at(s,b,4)<=3);if(!at(s,b,3))assert(!at(s,b,4));}}
S relabel(const S&s,const vector<int>&order){int n=nrail(s);vector<int>inv(n,-1);for(int i=0;i<(int)order.size();i++)inv[order[i]]=i;S out(order.size()*5,0);for(int i=0;i<(int)order.size();i++){int b=order[i];for(int j=0;j<5;j++){int v=at(s,b,j);if((j==0||j==2||j==3)&&v){assert(inv[v-1]>=0);v=inv[v-1]+1;}setv(out,i,j,v);}}return out;}
S canonical(const S&s){int n=nrail(s);S best;vector<int>o(n);for(int b=0;b<n;b++)for(int t:{1,-1}){for(int j=0;j<n;j++)o[j]=mod(b+t*j,n);S z=relabel(s,o);if(best.empty()||z<best)best=move(z);}return best;}
vector<vector<int>> runs(const S&s){int n=nrail(s);vector<int>deg(n),blocked(n),ori(n);for(int b=0;b<n;b++){int v=at(s,b,0);if(v){deg[b]++;deg[v-1]++;}if(at(s,b,1)||at(s,b,2)||at(s,b,3)||at(s,b,4))blocked[b]=1;for(int j:{2,3})if(at(s,b,j))blocked[at(s,b,j)-1]=1;}
 for(int b=0;b<n;b++)if(int v=at(s,b,0)){int c=v-1;if(deg[b]==1&&deg[c]==1&&!blocked[b]&&!blocked[c]){if((b+1)%n==c)ori[b]=1;else if((c+1)%n==b)ori[c]=-1;}}
 vector<int>starts;for(int b=0;b<n;b++)if(ori[b]&&ori[mod(b-2,n)]!=ori[b])starts.push_back(b);if(starts.empty())for(int b=0;b<n;b++)if(ori[b]){starts.push_back(b);break;}
 vector<vector<int>>ret;for(int b:starts){vector<int>a{b};int j=(b+2)%n;while(j!=b&&ori[j]==ori[b]){a.push_back(j);j=(j+2)%n;}ret.push_back(move(a));}return ret;}
S compress(const S&s){int n=nrail(s);vector<int>drop(n);for(auto&a:runs(s))for(int j=1;j<(int)a.size();j++){drop[a[j]]=drop[(a[j]+1)%n]=1;}vector<int>o;for(int b=0;b<n;b++)if(!drop[b])o.push_back(b);return canonical(relabel(s,o));}
S expand(const S&s,const vector<vector<int>>&rs,const vector<int>&extra){int n=nrail(s);vector<int>add(n),ori(n),inv(n);int m=n;for(int j=0;j<(int)rs.size();j++){assert(rs[j].size()==1);int b=rs[j][0],c=(b+1)%n;add[c]=extra[j];ori[c]=at(s,b,0)==c+1?1:-1;m+=2*extra[j];}assert(m<128);S out(5*m,0);int p=0;for(int b=0;b<n;b++){inv[b]=p++;for(int j=0;j<add[b];j++){if(ori[b]==1)setv(out,p,0,p+2);else setv(out,p+1,0,p+1);p+=2;}}assert(p==m);for(int b=0;b<n;b++)for(int j=0;j<5;j++){int v=at(s,b,j);if((j==0||j==2||j==3)&&v)v=inv[v-1]+1;setv(out,inv[b],j,v);}return out;}
struct Template {Mask inner,mark,allowed;int e,t;vector<uint8_t>I;};
struct Interval {Mask cov,plus;int start;};
map<int,vector<Template>> templates;
const vector<Template>& getTemplates(int n){auto it=templates.find(n);if(it!=templates.end())return it->second;Mask full=all(n);vector<Interval> iv;vector<tuple<Mask,Mask,int>> keys;for(int b=0;b<n;b++)for(int s:{1,-1}){Mask cov=bit(b);for(int l=1;l<=n;l++){int c=mod(b+s*l,n);cov|=bit(c);Mask plus=s==1?(bit(b)|bit(c)):(cov&~(bit(b)|bit(c)));iv.push_back({cov,plus,b});if(cov==full)keys.emplace_back(plus,bit(b),0);}}
 for(size_t i=0;i<iv.size();i++)for(size_t j=i+1;j<iv.size();j++){auto&a=iv[i];auto&b=iv[j];if(a.start==b.start||(a.cov|b.cov)!=full||((a.plus^b.plus)&a.cov&b.cov))continue;keys.emplace_back(a.plus|b.plus,bit(a.start)|bit(b.start),0);}
 keys.emplace_back(0,0,-1);keys.emplace_back(full,0,-1);sort(keys.begin(),keys.end());keys.erase(unique(keys.begin(),keys.end()),keys.end());vector<Template> ts;for(auto [inner,mark,e]:keys){if(e==0&&(inner==0||inner==full))continue;Template z{inner,mark,0,e,pop(mark),vector<uint8_t>(n)};Mask cov=0;for(int b=0;b<n;b++){int s=test(inner,b)?1:-1,c=b;Mask v=bit(b);do{c=mod(c+s,n);v|=bit(c);}while(test(inner,c)!=test(inner,b));z.I[b]=c;if(test(mark,b)){z.allowed|=bit(b)|bit(c);cov|=v;}}assert(e==-1||cov==full);ts.push_back(move(z));}
 cerr<<"templates "<<n<<" "<<ts.size()<<"\n";return templates.emplace(n,move(ts)).first->second;}
struct Geo{vector<uint8_t>out,xturn;int deficit;};
// Closed M cycles and X counter loss. P may have been reset at an earlier cut.
pair<int,int> transfer(const S&s,S&z,const Geo&g){int n=nrail(s);int h=0,l=0;vector<int>lc(2*n),rc(2*n);for(int b=0;b<n;b++){if(int v=at(s,b,0)){lc[b]=1;lc[n+v-1]=1;}if(int v=at(z,b,0)){rc[b]=1;rc[n+v-1]=1;}for(int k=0;k<2;k++){if(at(s,b,1)>>k&1){assert(!lc[k*n+b]);lc[k*n+b]=2;}if(at(z,b,1)>>k&1){assert(!rc[k*n+b]);rc[k*n+b]=2;}}}
 for(int color:{0,2}){int field=color==0?2:3;vector<int>used(2*n),free(n);for(int b=0;b<n;b++)free[b]=lc[b]==color;for(int b=0;b<n;b++)if(int v=at(s,b,field)){assert(lc[n+b]==color&&lc[v-1]==color);free[v-1]=0;}
  int cnt=0;auto walk=[&](int i){while(!used[i]){used[i]=1;cnt+=color==2?g.xturn[i]:0;int o=g.out[i];if(o>=n){assert(rc[o-n]==color);return o-n;}assert(lc[n+o]==color);if(color==2)cnt+=at(s,o,4);int v=at(s,o,field);if(!v)return -1;i=v-1;}return -2;};
  for(int b=0;b<n;b++)if(rc[n+b]==color){cnt=0;int q=walk(n+b);assert(q!=-2);if(q>=0){setv(z,b,field,q+1);if(color==2){setv(z,b,4,min(3,cnt));l+=max(0,cnt-3);}}else if(color==2)l+=cnt;}
  for(int b=0;b<n;b++)if(free[b]){cnt=0;assert(walk(b)!=-2);if(color==2)l+=cnt;}
  for(int b=0;b<n;b++)if(lc[b]==color&&!used[b]){cnt=0;assert(walk(b)==-2);if(color==0)h++;else{if(cnt<3)return {-1,0};l+=cnt-3;}}
 }
 return {h,l};}
long long tested=0,matched=0,transitions=0;
// Exact high-weight outgoing generation using signs forced by the left boundary.
template<class F> void outgoing(const S&s,int d,F emit){int n=nrail(s);validate(s);Mask full=all(n),forced=0,plus=0;vector<int>lc(2*n),mate(n,-1);for(int b=0;b<n;b++){if(int v=at(s,b,0)){lc[b]=1;lc[n+v-1]=1;mate[v-1]=b;}for(int k=0;k<2;k++)if(at(s,b,1)>>k&1){assert(!lc[k*n+b]);lc[k*n+b]=2;}}
 for(int b=0;b<n;b++){bool l=lc[b]!=0,r=lc[n+b]!=0;if(l==r)forced|=bit(b);else if(l)plus|=bit(b);}
 for(auto&t:getTemplates(n)){int base=t.e==-1?3:3*(t.t-1);if(base>d||(forced&~t.allowed))continue;int xmax=d-base;Mask fixed=plus&~t.allowed;
  for(Mask a=t.allowed;;a=(a-1)&t.allowed){Mask outer=fixed|a;tested++;Geo g{vector<uint8_t>(2*n),vector<uint8_t>(2*n),base};S z(5*n,0);vector<int>optional;vector<int>consumed(2*n);int x=0;bool ok=true;
   for(int b=0;b<n&&ok;b++){int c=t.I[b],sb=test(outer,b),sc=test(outer,c),i=sb?b:n+b,o=sc?n+c:c;g.out[i]=o;g.out[sb?n+b:b]=sb?b:n+b;bool li=i<n,lo=o<n;int ci=li?lc[i]:-1,co=lo?lc[n+o]:-1;if(li)consumed[i]=1;if(lo)consumed[n+o]=1;
    if(test(t.mark,b)){if((li&&ci!=0)||(lo&&co!=0))ok=false;continue;}
    if(!li&&!lo){assert(!sb&&sc);optional.push_back(b);setv(z,c,0,b+1);continue;}
    int color=li?ci:co;if(!color||(li&&lo&&ci!=co)){ok=false;break;}
    if(color==1){if(!(li&&lo&&at(s,b,0)==c+1)){ok=false;break;}}
    else{assert(color==2);x++;if(x>xmax){ok=false;break;}g.xturn[i]=1;if(!li)setv(z,b,1,at(z,b,1)|2);if(!lo)setv(z,c,1,at(z,c,1)|1);}
   }
   if(ok){for(int b=0;b<n&&ok;b++)if(int v=at(s,b,0)){int c=v-1;if(consumed[b]||consumed[n+c]){if(!(consumed[b]&&consumed[n+c]))ok=false;continue;}if(test(outer,b)||!test(outer,c)||!test(t.allowed,b)||!test(t.allowed,c)){ok=false;break;}assert(!at(z,b,0));setv(z,b,0,c+1);}
    for(int b=0;b<n&&ok;b++)for(int k=0;k<2;k++)if((at(s,b,1)>>k&1)&&!consumed[k*n+b]){if(!test(t.allowed,b)||test(outer,b)!=k){ok=false;break;}setv(z,b,1,at(z,b,1)|(1<<k));}
   }
   if(ok){matched++;auto choose=[&](auto&&self,int start,int remaining,int count)->void{g.deficit=base+x+count;S zz=z;auto [h,l]=transfer(s,zz,g);transitions++;if(h>=0){int nd=d+1-g.deficit-6*h-2*l;if(nd>0){validate(zz);emit(move(zz),nd);}}if(!remaining)return;for(int j=start;j<(int)optional.size();j++){int b=optional[j],c=t.I[b];assert(at(z,c,0)==b+1);setv(z,c,0,0);int oldb=at(z,b,1),oldc=at(z,c,1);setv(z,b,1,oldb|2);setv(z,c,1,oldc|1);g.xturn[n+b]=1;self(self,j+1,remaining-1,count+1);g.xturn[n+b]=0;setv(z,b,1,oldb);setv(z,c,1,oldc);setv(z,c,0,b+1);}};choose(choose,0,xmax-x,0);}
   if(!a)break;
  }
 }
}
// All positive seed columns have one marked adjacent-pair long path, all others C.
template<class F>void seeds(F emit){int n=10;Mask full=all(n);set<S> starts;for(auto&t:getTemplates(n))if(t.e==0&&t.t==1){for(Mask outer=0;outer<=full;outer++){bool ok=true;S s(n*5,0);for(int b=0;b<n;b++)if(!test(t.mark,b)){int c=t.I[b];if(test(outer,b)==test(outer,c)){ok=false;break;}if(test(outer,b))setv(s,b,0,c+1);}if(!ok)continue;vector<int>plus,minus;for(int b=0;b<n;b++)if(test(t.allowed,b))(test(outer,b)?minus:plus).push_back(b);auto pairs=[&](auto&&self,int j,Mask used,S q)->void{if(j<(int)plus.size()){self(self,j+1,used,q);for(int k:minus)if(!test(used,k)){S z=q;setv(z,plus[j],0,k+1);self(self,j+1,used|bit(k),move(z));}return;}vector<pair<int,int>>avail;for(int b:plus)if(!at(q,b,0))avail.emplace_back(b,1);for(int b:minus)if(!test(used,b))avail.emplace_back(b,2);for(int mask=0;mask<(1<<(int)avail.size());mask++){S z=q;vector<int>in,out;for(int k=0;k<(int)avail.size();k++)if(mask>>k&1){auto [b,v]=avail[k];setv(z,b,1,v);(v==1?in:out).push_back(b);}auto xp=[&](auto&&rec,int j,Mask used,S z)->void{if(j==(int)out.size()){starts.insert(canonical(z));return;}rec(rec,j+1,used,z);for(int b:in)if(!test(used,b)){S zz=z;setv(zz,out[j],3,b+1);for(int c=0;c<=3;c++){setv(zz,out[j],4,c);rec(rec,j+1,used|bit(b),zz);}}};xp(xp,0,0,z);}};pairs(pairs,0,0,s);}}
 cerr<<"seed boundaries "<<starts.size()<<"\n";for(auto&s:starts)outgoing(s,0,emit);}
int main(){constexpr int maxd=4;unordered_map<S,int>pot;deque<S>todo;long long expansions=0,relax=0;int maxexpanded=0;auto inc=[&](S s,int d){s=compress(s);validate(s);int &v=pot[s];if(d<=v)return;if(d>maxd){cerr<<"BOUND FAILURE "<<d<<" positive "<<pot.size()<<" n "<<nrail(s)<<"\n";exit(3);}v=d;todo.push_back(s);relax++;};seeds(inc);cerr<<"seed positive "<<pot.size()<<"\n";
 auto visit=[&](const S&s,int d,auto emit){auto rs=runs(s);int J=rs.size(),budget=J+6*d+10;vector<int>extra(J);auto enumerate=[&](auto&&self,int j,int left)->void{if(j==J){S z=expand(s,rs,extra);if(nrail(z)<10)return;assert(compress(z)==s);expansions++;maxexpanded=max(maxexpanded,nrail(z));outgoing(z,d,emit);return;}for(int k=0;k<=left;k++){extra[j]=k;self(self,j+1,left-k);}};enumerate(enumerate,0,budget);};
 while(!todo.empty()){S s=todo.front();todo.pop_front();visit(s,pot.at(s),inc);}
 vector<int>hist(maxd+1);int maxn=0,minn=128,maxJ=0;for(auto&[s,d]:pot){hist[d]++;maxn=max(maxn,nrail(s));minn=min(minn,nrail(s));maxJ=max(maxJ,(int)runs(s).size());}cerr<<"CLOSURE positive "<<pot.size()<<" relax "<<relax<<" expansions "<<expansions<<" tested "<<tested<<" matched "<<matched<<" transitions "<<transitions<<" min/max n "<<minn<<"/"<<maxn<<" maxJ "<<maxJ<<" maxexpanded "<<maxexpanded<<" hist";for(int d=1;d<=maxd;d++)cerr<<" "<<hist[d];cerr<<"\n";
 // A second pass checks all nontrivial seed and positive-source inequalities
 // against the final table without changing it.
 auto check=[&](S s,int d){s=compress(s);auto it=pot.find(s);assert(it!=pot.end()&&it->second>=d);};long long oldexp=expansions,oldtrans=transitions;seeds(check);for(auto&[s,d]:pot)visit(s,d,check);cerr<<"PASS UNIVERSAL verified expansions "<<expansions-oldexp<<" transitions "<<transitions-oldtrans<<" maxexpanded "<<maxexpanded<<"\n";
}
