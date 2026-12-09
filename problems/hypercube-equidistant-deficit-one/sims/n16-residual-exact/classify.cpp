#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
using A=array<uint8_t,64>;
struct Rep {vector<uint16_t> basis; A mult{}; array<U,64> col{};};
static U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
static vector<uint16_t> words(const vector<uint16_t>& b){vector<uint16_t> w{0};for(auto x:b){int s=w.size();for(int i=0;i<s;i++)w.push_back(w[i]^x);}return w;}
static A multiplicity(const vector<uint16_t>& b){A a{};for(int j=0;j<16;j++){int t=0;for(int i=0;i<(int)b.size();i++)t|=((b[i]>>j)&1)<<i;a[t]++;}return a;}
static array<int,64> walsh(const A& a,int N){array<int,64> f{};for(int i=0;i<N;i++)f[i]=a[i];for(int s=1;s<N;s*=2)for(int i=0;i<N;i+=s*2)for(int j=0;j<s;j++){int x=f[i+j],y=f[i+j+s];f[i+j]=x+y;f[i+j+s]=x-y;}return f;}
static U cheap(const A& a,int N,const array<int,64>& f){array<int,17> m{},w{};for(int i=0;i<N;i++){m[a[i]]++;w[abs(f[i])]++;}U h=0;for(int i=0;i<=16;i++)h=mix(h+1000*m[i]+w[i]+i);return h;}
static array<U,64> colors(const A& a,int N,const array<int,64>& f){array<U,64> c{};for(int x=0;x<N;x++){array<int,17> h{};for(int i=1;i<N;i++)h[(16-((__builtin_parity((unsigned)(i&x)))?-f[i]:f[i]))/2]++;U v=a[x]+1;for(int i=0;i<=16;i++)v=mix(v+128*h[i]+i);c[x]=v;}return c;}
// All pruning is invariant under affine coordinate changes. The final hull check
// explicitly matches every multiplicity, so hash collisions cannot cause false merges.
static bool equiv(const Rep& src,const A& a,const array<U,64>& c,int N){
    const A& b=src.mult;const auto& d=src.col;
    array<U,64> s1=d,s2=c;sort(s1.begin(),s1.begin()+N);sort(s2.begin(),s2.begin()+N);if(!equal(s1.begin(),s1.begin()+N,s2.begin()))return false;
    vector<int> p,span;uint64_t used=0;array<int,64> freq{};
    for(int x=0;x<N;x++)for(int y=0;y<N;y++)freq[x]+=(d[x]==d[y]&&b[x]==b[y]);
    while((int)span.size()<N){int best=-1;
        for(int x=0;x<N;x++)if(b[x]&&!(used>>x&1))if(best<0||freq[x]<freq[best]||(freq[x]==freq[best]&&b[x]>b[best]))best=x;
        assert(best>=0);p.push_back(best);
        if(span.empty()){span.push_back(best);used|=1ULL<<best;}else{int delta=best^p[0],k=span.size();for(int i=0;i<k;i++){int z=span[i]^delta;span.push_back(z);used|=1ULL<<z;}}
    }
    array<int,64> image{};
    function<bool(int,uint64_t)> dfs=[&](int level,uint64_t mask){
        if(level==(int)p.size())return true;int x=p[level],sz=level?1<<(level-1):0;
        for(int y=0;y<N;y++)if(!(mask>>y&1)&&a[y]==b[x]&&c[y]==d[x]){
            if(!level){image[0]=y;if(dfs(1,1ULL<<y))return true;continue;}
            int delta=y^image[0];bool ok=true;uint64_t newmask=mask;
            for(int i=0;i<sz;i++){int z=image[i]^delta,old=span[i+sz];if(a[z]!=b[old]||c[z]!=d[old]){ok=false;break;}image[i+sz]=z;newmask|=1ULL<<z;}
            if(ok&&dfs(level+1,newmask))return true;
        }return false;
    };return dfs(0,0);
}
static vector<uint16_t> complement(const vector<uint16_t>& b){array<uint16_t,15> piv{};auto add=[&](uint16_t x){for(int i=14;i>=0;i--)if(x>>i&1){if(piv[i])x^=piv[i];else{piv[i]=x;return true;}}return false;};for(auto x:b){bool ok=add(x);assert(ok);if(!ok)throw runtime_error("dependent basis");}vector<uint16_t> out;for(int i=0;i<14;i++){uint16_t x=(1<<i)|(1<<14);if(add(x))out.push_back(x);}assert(out.size()+b.size()==14);return out;}
static void save(const vector<Rep>& v,int r){ofstream f("codes-r"+to_string(r)+".txt");for(auto& x:v){for(auto b:x.basis)f<<b<<' ';f<<'\n';}}
static vector<Rep> load(int r){ifstream f("codes-r"+to_string(r)+".txt");vector<Rep> out;string s;while(getline(f,s)){istringstream ss(s);Rep p;int b;while(ss>>b)p.basis.push_back(b);assert(p.basis.size()==r);p.mult=multiplicity(p.basis);p.col=colors(p.mult,1<<r,walsh(p.mult,1<<r));out.push_back(p);}return out;}
int main(int argc,char**argv){int finish=argc>1?atoi(argv[1]):6,start=argc>2?atoi(argv[2]):0;vector<Rep> prev=start?load(start):vector<Rep>(1);assert(!prev.empty());for(int r=start+1;r<=finish;r++){auto t=chrono::steady_clock::now();int N=1<<r;vector<Rep> next;unordered_map<U,vector<int>> buckets;long long generated=0,raw=0,tests=0;int done=0;for(auto& p:prev){auto co=words(complement(p.basis));set<A> seen;auto b=p.basis;b.push_back(0);for(int i=1;i<(int)co.size();i++){generated++;b.back()=co[i];A a=multiplicity(b);if(!seen.insert(a).second)continue;raw++;auto f=walsh(a,N);U key=cheap(a,N,f);auto c=colors(a,N,f);auto& bucket=buckets[key];bool found=false;for(int j:bucket){tests++;if(equiv(next[j],a,c,N)){found=true;break;}}if(!found){bucket.push_back(next.size());next.push_back({b,a,c});}}
        done++;if(done%100==0)cerr<<"r="<<r<<" parents="<<done<<'/'<<prev.size()<<" reps="<<next.size()<<" raw="<<raw<<" tests="<<tests<<"\n";
    }save(next,r);cerr<<"DONE rank="<<r<<" parents="<<prev.size()<<" generated="<<generated<<" raw="<<raw<<" tests="<<tests<<" reps="<<next.size()<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";prev=move(next);}return 0;}
