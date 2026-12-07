// Literal exhaustive census + greedy band/deadline criterion for arbitrary disjoint read-once CNFs.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Vec=vector<int>;
using Clause=vector<pair<int,int>>; // one-based indices, positive thresholds
using Target=vector<Clause>;
static uint64_t nodes=0,words=0,alltargets=0,witnesscalls=0;
static bool park(const Vec&a,const Vec&r){
    ++witnesscalls;Mask H=(1u<<a.size())-1;
    for(size_t i=0;i<a.size();++i){int x=a[i]-1;Mask low=H&((1u<<(x+1))-1)&~((1u<<max(0,x-r[i]))-1);if(low){H^=1u<<(31-__builtin_clz(low));continue;}Mask high=H&~((1u<<(x+1))-1);if(!high)return false;H^=high&-high;}
    return true;
}
static bool below(const Vec&a,const Vec&b){for(size_t i=0;i<a.size();++i)if(a[i]>b[i])return false;return true;}
static void traces(const Vec&a,Vec&r,Mask H,int i,vector<Vec>&mins){
    ++nodes;
    if(!H){for(const auto&m:mins)if(below(m,r))return;mins.erase(remove_if(mins.begin(),mins.end(),[&](const auto&m){return below(r,m);}),mins.end());mins.push_back(r);return;}
    int x=a[i]-1;
    if(H>>x&1){r[i]=0;traces(a,r,H^(1u<<x),i+1,mins);return;}
    Mask high=H&~((1u<<(x+1))-1),low=H&((1u<<x)-1);
    if(high){r[i]=0;traces(a,r,H^(high&-high),i+1,mins);}
    if(low){int p=31-__builtin_clz(low);if(x-p<=i){r[i]=x-p;traces(a,r,H^(1u<<p),i+1,mins);}}
}
static bool detect(const vector<Vec>&mins,Target&g){
    g.clear();assert(!mins.empty());int n=mins[0].size(),q=-1;Vec t(n);vector<Mask>supports;Mask all=0;
    for(auto&m:mins){Mask s=0;for(int i=1;i<n;++i)if(m[i]){if(t[i]&&t[i]!=m[i])return false;t[i]=m[i];s|=1u<<i;}int c=__builtin_popcount(s);if(q<0)q=c;else if(q!=c)return false;supports.push_back(s);all|=s;}
    Mask todo=all;size_t prod=1;
    while(todo){int x=__builtin_ctz(todo);Mask grp=1u<<x;for(int y=x+1;y<n;++y)if(todo>>y&1){bool co=false;for(Mask s:supports)if((s>>x&1)&&(s>>y&1)){co=true;break;}if(!co)grp|=1u<<y;}
        todo&=~grp;Clause cl;while(grp){int j=__builtin_ctz(grp);cl.emplace_back(j+1,t[j]);grp&=grp-1;}prod*=cl.size();g.push_back(move(cl));}
    if(g.size()!=size_t(q)||prod!=mins.size())return false;
    for(Mask s:supports)for(auto&c:g){int z=0;for(auto[i,t0]:c)z+=s>>(i-1)&1;if(z!=1)return false;}
    return true;
}
static bool nextword(Vec&a,int n){for(int i=int(a.size())-1;i>=0;--i){if(++a[i]<=n)return true;a[i]=1;}return false;}
// General disjoint read-once CNFs. Sort clauses by last marker, not first marker.
static bool construct(int n,const Target&G,Vec&a){
    struct Job{int pref,deadline;};
    Target gsort=G;sort(gsort.begin(),gsort.end(),[](auto&x,auto&y){return x.back().first<y.back().first;});
    vector<bool>marked(n+1);for(auto&g:G)for(auto[i,t]:g)marked[i]=true;
    Vec U;for(int i=1;i<=n;++i)if(!marked[i])U.push_back(i);
    Vec old;vector<Job>jobs;vector<pair<int,int>> earlier;int S=0;a.assign(n,0);
    for(auto&g:gsort){int m=g.size(),d=old.size();if(d>m-1)return false;Vec t;for(auto[i,t0]:g)t.push_back(t0);Vec v;
        int s;if(m==1)s=max(1,t[0]+1-S);else{Vec w=t;for(int j=m-2;j>=0;--j)w[j]=min(w[j],w[j+1]);int x=0;for(int j=0;j<m-1;++j){x=max({x+1,t[j]+1,w[j+1]});v.push_back(x);}s=max(v.back()+1,t.back()+1);}
        int next=S+s;if(next>n)return false;int h=n+1-next;
        for(auto[i,t0]:g)a[i-1]=h+t0;
        vector<bool>reserved(s);for(int x:v)reserved[x]=true;
        for(int x=1;x<s;++x)if(!reserved[x]){int dl=g.back().first;for(int l=0;l<m-1;++l)if(x<v[l]){dl=g[l].first;break;}jobs.push_back({h+x,dl});}
        // B-first leftovers: low reserved holes followed by all older holes.
        sort(old.begin(),old.end());Vec R;for(int l=0;l<m-1-d;++l)R.push_back(h+v[l]);R.insert(R.end(),old.begin(),old.end());assert(int(R.size())==m-1);
        for(int l=0;l<m-1;++l){int i=g[l].first;if(R[l]<=a[i-1])return false;
            for(auto[j,p]:earlier)if(p<R[l]&&j>=i)return false;
            for(auto&job:jobs)if(job.pref<R[l])job.deadline=min(job.deadline,i);
        }
        // Extend old deficit holes by the unfilled current reserved slots.
        Vec slots{0};slots.insert(slots.end(),v.begin(),v.begin()+(m-1-d));
        for(int x:t){auto p=upper_bound(slots.begin(),slots.end(),x);if(p!=slots.begin())slots.erase(--p);}
        for(int x:slots)old.push_back(h+x);
        for(auto[i,t0]:g)earlier.emplace_back(i,a[i-1]);
        S=next;
    }
    for(int x=1;x<n+1-S;++x)jobs.push_back({x,n+1});
    assert(jobs.size()==U.size());sort(jobs.begin(),jobs.end(),[](auto&x,auto&y){return x.deadline!=y.deadline?x.deadline<y.deadline:x.pref<y.pref;});
    for(size_t j=0;j<U.size();++j){if(U[j]>=jobs[j].deadline)return false;a[U[j]-1]=jobs[j].pref;}
    for(int x:a)assert(1<=x&&x<=n);
    return true;
}
// Fenwick implementation of the same criterion, O(n log n) time and O(n) space.
struct MaxBIT{Vec t;explicit MaxBIT(int n):t(n+1){}void add(int x,int v){for(int n=t.size();x<n;x+=x&-x)t[x]=max(t[x],v);}int query(int x)const{int z=0;for(;x;x-=x&-x)z=max(z,t[x]);return z;}};
struct MinBIT{Vec t;explicit MinBIT(int n):t(n+1,n+1){}void add(int x,int v){for(int n=t.size();x<n;x+=x&-x)t[x]=min(t[x],v);}int query(int x)const{int z=t.size();for(;x;x-=x&-x)z=min(z,t[x]);return z;}};
static bool construct_fast(int n,const Target&G,Vec&a){
    struct Job{int pref,deadline,band;};
    Target gsort=G;sort(gsort.begin(),gsort.end(),[](auto&x,auto&y){return x.back().first<y.back().first;});
    vector<bool>marked(n+1);for(auto&g:G)for(auto[i,t]:g)marked[i]=true;
    Vec U;for(int i=1;i<=n;++i)if(!marked[i])U.push_back(i);
    Vec old;vector<Job>jobs;vector<size_t>start{0};vector<vector<pair<int,int>>>events;MaxBIT earlier(n);int S=0;a.assign(n,0);
    for(int b=0;b<int(gsort.size());++b){const auto&g=gsort[b];int m=g.size(),d=old.size();if(d>m-1)return false;Vec t;for(auto[i,t0]:g)t.push_back(t0);Vec v;
        int s;if(m==1)s=max(1,t[0]+1-S);else{Vec w=t;for(int j=m-2;j>=0;--j)w[j]=min(w[j],w[j+1]);int x=0;for(int j=0;j<m-1;++j){x=max({x+1,t[j]+1,w[j+1]});v.push_back(x);}s=max(v.back()+1,t.back()+1);}
        int next=S+s;if(next>n)return false;int h=n+1-next;
        for(auto[i,t0]:g)a[i-1]=h+t0;
        vector<bool>reserved(s);for(int x:v)reserved[x]=true;size_t l=0;
        for(int x=1;x<s;++x)if(!reserved[x]){while(l<v.size()&&v[l]<=x)++l;int dl=l<v.size()?g[l].first:g.back().first;jobs.push_back({h+x,dl,b});}
        start.push_back(jobs.size());
        Vec R;for(int j=0;j<m-1-d;++j)R.push_back(h+v[j]);R.insert(R.end(),old.begin(),old.end());assert(int(R.size())==m-1);events.emplace_back();
        for(int j=0;j<m-1;++j){int i=g[j].first;if(R[j]<=a[i-1]||earlier.query(R[j]-1)>=i)return false;events.back().emplace_back(R[j],i);}
        set<int>slots{0};slots.insert(v.begin(),v.begin()+(m-1-d));for(int x:t){auto p=slots.upper_bound(x);if(p!=slots.begin())slots.erase(--p);}
        Vec added;for(int x:slots)added.push_back(h+x);added.insert(added.end(),old.begin(),old.end());old.swap(added);
        for(auto[i,t0]:g)earlier.add(a[i-1],i);
        S=next;
    }
    MinBIT later(n);for(int b=int(gsort.size())-1;b>=0;--b){for(auto[R,i]:events[b])later.add(n+1-R,i);for(size_t j=start[b];j<start[b+1];++j)jobs[j].deadline=min(jobs[j].deadline,later.query(n-jobs[j].pref));}
    for(int x=1;x<n+1-S;++x)jobs.push_back({x,n+1,int(gsort.size())});
    assert(jobs.size()==U.size());sort(jobs.begin(),jobs.end(),[](auto&x,auto&y){return x.deadline!=y.deadline?x.deadline<y.deadline:x.pref<y.pref;});
    for(size_t j=0;j<U.size();++j){if(U[j]>=jobs[j].deadline)return false;a[U[j]-1]=jobs[j].pref;}
    for(int x:a)assert(1<=x&&x<=n);
    return true;
}
static void check_positive(const Target&g,const Vec&a,Vec&r,int b){if(b==int(g.size())){assert(park(a,r));return;}for(auto[i,t]:g[b]){r[i-1]=t;check_positive(g,a,r,b+1);r[i-1]=0;}}
static void check_witness(const Target&g,const Vec&a,bool full){int n=a.size();Vec r(n);check_positive(g,a,r,0);for(auto&cl:g){for(int i=0;i<n;++i)r[i]=i;for(auto[i,t]:cl)r[i-1]=t-1;assert(!park(a,r));}
    if(full){fill(r.begin(),r.end(),0);do{bool want=true;for(auto&cl:g){bool ok=false;for(auto[i,t]:cl)ok|=r[i-1]>=t;want&=ok;}assert(park(a,r)==want);int i=n-1;while(i>=0&&++r[i]>i){r[i]=0;--i;}if(i<0)break;}while(true);}}
static void enumerate(int n,int i,Target&g,set<Target>&pred,bool full){
    if(i>n){++alltargets;Vec a,b;bool slow=construct(n,g,a),fast=construct_fast(n,g,b);assert(slow==fast);if(fast){assert(a==b);check_witness(g,b,full);pred.insert(g);}return;}
    enumerate(n,i+1,g,pred,full);
    for(int t=1;t<i;++t){for(size_t b=0;b<g.size();++b){g[b].emplace_back(i,t);enumerate(n,i+1,g,pred,full);g[b].pop_back();}g.push_back({{i,t}});enumerate(n,i+1,g,pred,full);g.pop_back();}
}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):7;int minn=argc>2?atoi(argv[2]):1;assert(1<=minn&&minn<=maxn&&maxn<=10);
    for(int n=minn;n<=maxn;++n){nodes=words=alltargets=witnesscalls=0;set<Target>A,P;Vec a(n,1),r(n);Target g;vector<Vec>mins;
        do{++words;mins.clear();traces(a,r,(1u<<n)-1,0,mins);if(detect(mins,g))A.insert(g);}while(nextword(a,n));
        enumerate(n,2,g=Target{},P,n<=6);if(A!=P){for(auto&x:A)if(!P.count(x)){cerr<<"Missing real target: ";for(auto&cl:x){cerr<<"[";for(auto[i,t]:cl)cerr<<i<<":"<<t<<",";cerr<<"]";}cerr<<"\n";break;}for(auto&x:P)if(!A.count(x)){cerr<<"Extra predicted target\n";break;}return 1;}
        cout<<"n="<<n<<" words="<<words<<" trace_nodes="<<nodes<<" targets="<<alltargets<<" realized="<<P.size()<<" witness_calls="<<witnesscalls<<" PASS"<<endl;
    }
}
