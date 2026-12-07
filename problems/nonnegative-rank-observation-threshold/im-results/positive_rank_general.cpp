// Exact positive-only observation threshold certificate for rank five.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);} int first(U x){return __builtin_ctzll(x);}
using A=array<U,64>;
A initial(int q){A a{};for(int j=0;j<q;j++)a[j]=1ull<<j;return a;}
bool add(A& a,U row){U merged=0;for(U r=row;r;r&=r-1){U c=a[first(r)];if(merged&c)return false;merged|=c;}for(U r=merged;r;r&=r-1)a[first(r)]=merged;return true;}
bool packgo(const vector<U>& rows,const vector<int>& suffix,int at,const A& a,int weight,int T){
 if(weight>=T)return true;
 for(int j=at;j<(int)rows.size()&&weight+suffix[j]>=T;j++){A b=a;if(add(b,rows[j])&&packgo(rows,suffix,j+1,b,weight+pc(rows[j]),T))return true;}return false;
}
bool pack(const vector<U>& rows,int q,int T,bool force_last=false){
 vector<int>s(rows.size()+1);for(int i=(int)rows.size()-1;i>=0;i--)s[i]=s[i+1]+pc(rows[i]);
 if(!force_last)return packgo(rows,s,0,initial(q),0,T);
 if(rows.empty())return false;
 vector<U> rr(rows.begin(),rows.end()-1);vector<int>ss(rr.size()+1);for(int i=(int)rr.size()-1;i>=0;i--)ss[i]=ss[i+1]+pc(rr[i]);A a=initial(q);add(a,rows.back());return packgo(rr,ss,0,a,pc(rows.back()),T);
}
bool forest(const vector<U>& rows,int q,U rset,U cset){A a=initial(q);for(U s=rset;s;s&=s-1)if(!add(a,rows[first(s)]&cset))return false;return true;}
vector<U> columns(const vector<U>& rows,int q){vector<U> c(q);for(int i=0;i<(int)rows.size();i++)for(U s=rows[i];s;s&=s-1)c[first(s)]|=1ull<<i;return c;}
bool connected(const vector<U>&rows,const vector<U>&cols){U rs=1,cs=0;while(true){U nr=rs,nc=cs;for(U s=rs;s;s&=s-1)nc|=rows[first(s)];for(U s=nc;s;s&=s-1)nr|=cols[first(s)];if(nr==rs&&nc==cs)return pc(rs)==(int)rows.size()&&pc(cs)==(int)cols.size();rs=nr;cs=nc;}}
bool partgo(const vector<U>&r,int q,int k,U left){if(pc(left)<=k)return true;if(!k)return false;U i=left&-left;for(U s=left;s;s=(s-1)&left)if((s&i)&&pc(s)<=pc(left)-k+1&&forest(r,q,s, (1ull<<q)-1)&&partgo(r,q,k-1,left^s))return true;return false;}
struct Cover{vector<U> maximal;array<vector<U>,64> by;unordered_set<uint64_t> fail;int m;
 bool go(U rem,int k){if(!rem)return true;if(k==0)return false;uint64_t key=uint64_t(rem)*16+k;if(fail.count(key))return false;int e=-1,best=INT32_MAX,maxcnt=0;for(U v:maximal){int z=pc(v&rem);maxcnt=max(maxcnt,z);if((v&rem)==rem)return true;}if(maxcnt*k<pc(rem)){fail.insert(key);return false;}for(U s=rem;s;s&=s-1){int i=first(s);if((int)by[i].size()<best){e=i;best=by[i].size();}}vector<U> candidates=by[e];sort(candidates.begin(),candidates.end(),[&](U a,U b){return pc(a&rem)>pc(b&rem);});for(U v:candidates)if(go(rem&~v,k-1))return true;fail.insert(key);return false;}
 bool check(const vector<U>&r,int q,int rank){int p=r.size();m=0;vector<U>rm(p),cm(q);for(int i=0;i<p;i++)for(U s=r[i];s;s&=s-1){int j=first(s);rm[i]|=1ull<<m;cm[j]|=1ull<<m;m++;}assert(m<60);vector<U>ru(1ull<<p),cu(1ull<<q);for(U s=1;s<ru.size();s++){int i=first(s);ru[s]=ru[s&(s-1)]|rm[i];}for(U s=1;s<cu.size();s++){int i=first(s);cu[s]=cu[s&(s-1)]|cm[i];}unordered_set<U> masks;for(U s=1;s<ru.size();s++)for(U t=1;t<cu.size();t++){U v=ru[s]&cu[t];if(v&&!masks.count(v)&&forest(r,q,s,t))masks.insert(v);}vector<U> all(masks.begin(),masks.end());sort(all.begin(),all.end(),[](U a,U b){return pc(a)>pc(b)||(pc(a)==pc(b)&&a<b);});for(U v:all){bool subset=false;for(U w:maximal)if((v&w)==v){subset=true;break;}if(!subset){maximal.push_back(v);for(U s=v;s;s&=s-1)by[first(s)].push_back(v);}}return go((1ull<<m)-1,rank);}
};
struct Group{int st,n,d;};
struct Counts{uint64_t rowpack=0,complete=0,colpack=0,disconn=0,residual=0,partition=0,rowcomb=0,covered=0,bad=0;};
struct Search{
 int m,p,q,T,D,rank;vector<U>rows;Counts c;vector<vector<U>> bads;
 void leaf(){auto cols=columns(rows,q);for(U v:cols)if(pc(v)<2)return;c.complete++;if(pack(cols,p,T)){c.colpack++;return;}if(!connected(rows,cols)){c.disconn++;return;}c.residual++;if(partgo(rows,q,rank,(1ull<<p)-1)||partgo(cols,p,rank,(1ull<<q)-1)){c.partition++;return;}
 if((p==rank+1&&none_of(cols.begin(),cols.end(),[&](U v){return pc(v)==p;}))||(q==rank+1&&none_of(rows.begin(),rows.end(),[&](U v){return pc(v)==q;}))){c.rowcomb++;return;}
 Cover x;if(x.check(rows,q,rank)){c.covered++;return;}c.bad++;bads.push_back(rows);
 }
 void rec(const vector<Group>&g,int left,int cap){int i=rows.size();if(i==p){if(left==0)leaf();return;}int rem=p-i-1,lo=(left+p-i-1)/(p-i),hi=min({cap,left-2*rem,q,D});for(int d=hi;d>=max(2,lo);d--){vector<Group>ng;choose(g,0,d,d,0,ng,0,left,rem);}}
 void choose(const vector<Group>&g,int k,int deg,int need,U mask,vector<Group>&ng,int minneeded,int left,int rem){if(k==(int)g.size()){if(need||minneeded>left-deg)return;if(!rows.empty()&&pc(rows.back())==deg&&mask<rows.back())return;rows.push_back(mask);if(pack(rows,q,T,true))c.rowpack++;else rec(ng,left-deg,deg);rows.pop_back();return;}auto [st,n,d]=g[k];for(int x=0;x<=min(d<D?n:0,need);x++){if(d+rem<2&&n>x)continue;if(d+1+rem<2&&x)continue;int old=ng.size();if(n>x)ng.push_back({st,n-x,d});if(x)ng.push_back({st+n-x,x,d+1});U mask2=mask|(x?((1ull<<x)-1)<<(q-st-n):0);choose(g,k+1,deg,need-x,mask2,ng,minneeded+(n-x)*max(0,2-d)+x*max(0,1-d),left,rem);ng.resize(old);}}
};
int main(int argc,char**argv){int m=argc>1?atoi(argv[1]):33,rank=argc>2?atoi(argv[2]):6,prev=argc>3?atoi(argv[3]):25;assert(m<60&&rank<16);int p0=argc>4?atoi(argv[4]):rank+1,p1=argc>4?p0:m/2;
 for(int p=p0;p<=p1;p++){int q0=argc>5?atoi(argv[5]):p,q1=argc>5?q0:m/2;for(int q=q0;q<=q1;q++){int T=m-prev,D=T-1;if(p<rank+1||q<p||p+q>m+1||m>p*D||m>q*D)continue;auto start=chrono::steady_clock::now();Search s{m,p,q,T,D,rank};s.rec({{0,q,0}},m,D);auto c=s.c;printf("size %d %d %d rowpack %llu complete %llu colpack %llu disconn %llu residual %llu partition %llu rowcomb %llu cover %llu BAD %llu time %.3f\n",m,p,q,(unsigned long long)c.rowpack,(unsigned long long)c.complete,(unsigned long long)c.colpack,(unsigned long long)c.disconn,(unsigned long long)c.residual,(unsigned long long)c.partition,(unsigned long long)c.rowcomb,(unsigned long long)c.covered,(unsigned long long)c.bad,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);for(auto&r:s.bads){printf("BADPAT %d %d",p,q);for(U x:r)printf(" %llu",(unsigned long long)x);puts("");}}}
}
