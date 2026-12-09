#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <filesystem>
#include <cstdio>
#include <iostream>
#include <numeric>
#include <thread>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint64_t;
constexpr int N=9;
using Tuple=array<uint16_t,N>;
struct Hash { size_t operator()(Tuple const&x)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto a:x) h=(h^a)*0xbf58476d1ce4e5b9ULL;return h^(h>>32);} };
int L=68,M=25,CAP=0;vector<int> B;vector<vector<vector<Mask>>> masks;vector<uint8_t> split1,split2,split3;vector<uint64_t> split4;
struct Count{uint64_t bal=0,ext=0,impossible=0,nonimpossible=0,splits=0,exact=0,nodes=0;vector<Tuple> bad;};
inline int sumtop(int m,int t){return t*(2*m-t);}
int bmin(int m,int l){for(int k=1+(l%2==0);k<=m;k+=2)if(sumtop(m,k)>=l)return k;return m+2;}
void make_split(int k){
    const int d=CAP+1,dim=k-1;size_t sz=1,full=1;for(int i=0;i<dim;i++)sz*=d;for(int i=0;i<k;i++)full*=d;
    if(k==2)split2.assign(full,0);else if(k==3)split3.assign(full,0);else split4.assign((full+63)/64,0);
    vector<uint8_t> prev(sz),cur(sz);vector<size_t> active{0},next;prev[0]=1;int total=0;
    vector<size_t> strides(dim,1);for(int i=1;i<dim;i++)strides[i]=strides[i-1]*d;
    for(int t=1;t<=M;t++){
        int w=2*(M-t)+1;total+=w;if(total>k*CAP)break;
        next.clear();
        for(size_t a:active){int rem=total-w;for(int i=0;i<dim;i++)rem-=(a/strides[i])%d;
            if(rem+w<=CAP&&!cur[a]){cur[a]=1;next.push_back(a);}
            if(rem<=CAP)for(int i=0;i<dim;i++)if(int((a/strides[i])%d)+w<=CAP){size_t b=a+w*strides[i];if(!cur[b]){cur[b]=1;next.push_back(b);}}
        }
        for(size_t a:active)prev[a]=0;
        active.swap(next);prev.swap(cur);
        if(total<k*L)continue;
        for(size_t a:active){int rem=total;bool ok=true;int last=L;for(int i=0;i<dim;i++){int x=(a/strides[i])%d;if(x<last){ok=false;break;}last=x;rem-=x;}
            if(ok&&rem>=last&&rem<=CAP){size_t q=a+rem*sz;if(k==2)split2[q]=1;else if(k==3)split3[q]=1;else split4[q/64]|=1ULL<<(q%64);}
        }
    }
}
inline bool split_cert(const Tuple&x){
    for(int i=0;i<N;i++)if(split1[x[i]])return true;
    const size_t d=CAP+1,d2=d*d,d3=d2*d;
    for(int j=1;j<N&&x[j]<=CAP;j++)for(int i=0;i<j;i++)if(split2[x[i]+d*x[j]])return true;
    for(int k=2;k<N&&x[k]<=CAP;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++)if(split3[x[i]+d*x[j]+d2*x[k]])return true;
    for(int h=3;h<N&&x[h]<=CAP;h++)for(int k=2;k<h;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++){size_t q=x[i]+d*x[j]+d2*x[k]+d3*x[h];if(split4[q/64]>>(q%64)&1)return true;}
    return false;
}
void subgen(int idx,int sum,int cnt,Mask mask){
    if(sum>CAP)return;
    if(sum>=L){if((int)masks[sum].size()<=cnt)masks[sum].resize(cnt+1);masks[sum][cnt].push_back(mask);}
    for(int i=idx;i<M;i++){int ns=sum+2*i+1;if(ns>CAP)break;subgen(i+1,ns,cnt+1,mask|(Mask(1)<<i));}
}
bool subset_sum(Mask avail,int t){
    uint64_t dp[64]={1};assert(t/64<64);
    while(avail){int i=__builtin_ctzll(avail);avail&=avail-1;int w=2*i+1;if(w>t)continue;int q=w/64,r=w%64;for(int j=t/64;j>=q;j--){uint64_t a=dp[j-q]<<r;if(r&&j>q)a|=dp[j-q-1]>>(64-r);dp[j]|=a;}}
    return (dp[t/64]>>(t%64))&1;
}
bool search(Mask,const uint16_t*,int,Count&);
bool gen_large(Mask avail,Mask choices,int target,int cnt,const uint16_t* rem,int n,Count&c){
    if(cnt==0)return target==0&&search(avail,rem,n,c);
    if(target<=0||__builtin_popcountll(choices)<cnt)return false;
    Mask low=choices,high=choices;int lo=0,hi=0;
    for(int i=0;i<cnt;i++){int a=__builtin_ctzll(low),b=63-__builtin_clzll(high);lo+=2*a+1;hi+=2*b+1;low&=low-1;high^=Mask(1)<<b;}
    if(target<lo||target>hi)return false;
    while(choices){int a=63-__builtin_clzll(choices);Mask bit=Mask(1)<<a;choices^=bit;int w=2*a+1;if(w<=target&&gen_large(avail^bit,choices,target-w,cnt-1,rem,n,c))return true;if(__builtin_popcountll(choices)<cnt)break;}
    return false;
}
bool search(Mask avail,const uint16_t*x,int n,Count&c){
    ++c.nodes;if(n<=1)return true;if(n==2)return subset_sum(avail,x[0]);
    int cnt=__builtin_popcountll(avail);if(cnt<n)return false;
    int ps[65]={},ss[65]={},r=0;Mask a=avail;while(a){int i=63-__builtin_clzll(a);a^=Mask(1)<<i;ps[r+1]=ps[r]+2*i+1;r++;}for(int j=0;j<=cnt;j++)ss[j]=ps[cnt]-ps[cnt-j];
    int minc[N],maxc[N],sm=0,sx=0;
    for(int i=0;i<n;i++){
        int k=1+(x[i]%2==0);while(k<=cnt&&ps[k]<x[i])k+=2;if(k>cnt||ss[k]>x[i])return false;
        minc[i]=k;sm+=k;
        while(k+2<=cnt&&ss[k+2]<=x[i])k+=2;maxc[i]=k;sx+=k;
    }
    if(sm>cnt||sx<cnt)return false;
    int g=0,blo=0,bhi=0;size_t best=SIZE_MAX;
    for(int i=0;i<n;i++){
        int t=x[i],lo=max(minc[i],cnt-(sx-maxc[i])),hi=min(maxc[i],cnt-(sm-minc[i]));
        if((lo-t)%2)lo++;if((hi-t)%2)hi--;if(lo>hi)return false;
        size_t score=0;
        if(t<=CAP){for(int k=lo;k<=hi;k+=2)if(k<(int)masks[t].size())score+=masks[t][k].size();if(!score)return false;}
        else score=SIZE_MAX-1;
        if(score<best){best=score;g=i;blo=lo;bhi=hi;}
    }
    int t=x[g],lo=blo,hi=bhi;uint16_t rem[N];int j=0;for(int i=0;i<n;i++)if(i!=g)rem[j++]=x[i];
    int mid=lo;double avg=double(ps[cnt])/cnt;for(int k=lo;k<=hi;k+=2)if(abs(k-t/avg)<abs(mid-t/avg))mid=k;
    for(int delta=0;delta<=hi-lo;delta+=2)for(int sign: {1,-1}){
        if(!delta&&sign<0)continue;int k=mid+sign*delta;if(k<lo||k>hi)continue;
        if(t<=CAP){if(k>=(int)masks[t].size())continue;for(Mask sub:masks[t][k])if((sub&avail)==sub&&search(avail^sub,rem,n-1,c))return true;}
        else if(gen_large(avail,avail,t,k,rem,n-1,c))return true;
    }
    return false;
}
void classify(const Tuple&x,Count&c){
    int k=0;for(int i=0;i<N;i++)k+=B[x[i]];if(k>M){++c.impossible;c.bad.push_back(x);return;}
    if(split_cert(x)){++c.splits;return;}
    ++c.exact;uint64_t before=c.nodes;
    if(!search((Mask(1)<<M)-1,x.data(),N,c)){++c.nonimpossible;c.bad.push_back(x);cerr<<"NONIMPOSSIBLE m="<<M<<":";for(int v:x)cerr<<" "<<v;cerr<<" nodes="<<c.nodes-before<<"\n";}
}
void enum_bal(int idx,int lo,int rem,int cap,Tuple &x,Count&c){
    if(idx==N-1){if(rem>=lo&&rem<=cap){x[idx]=rem;++c.bal;classify(x,c);}return;}
    int hi=min(cap,rem/(N-idx));lo=max(lo,rem-(N-idx-1)*cap);for(int a=lo;a<=hi;a++){x[idx]=a;enum_bal(idx+1,a,rem-a,cap,x,c);}
}
void setup(int m,int l){
    M=m;L=l;int S=M*M;CAP=L+2*M-2;
    B.resize(S+1);for(int i=1;i<=S;i++)B[i]=bmin(M,i);
    masks.clear();masks.resize(CAP+1);subgen(0,0,0,0);
    split1.assign(S+1,0);for(int t=1;t<=M;t++)split1[sumtop(M,t)]=1;
    make_split(2);make_split(3);make_split(4);
}
void accumulate(Count&to,Count&from){
    to.bal+=from.bal;to.ext+=from.ext;to.impossible+=from.impossible;to.nonimpossible+=from.nonimpossible;to.splits+=from.splits;to.exact+=from.exact;to.nodes+=from.nodes;
    to.bad.insert(to.bad.end(),from.bad.begin(),from.bad.end());
}
string directory(){return "shards-"+to_string(L)+"-"+to_string(M);}
string path_for(int a,int b){return directory()+"/"+to_string(a)+"-"+to_string(b)+".done";}
vector<pair<int,int>> task_list(){
    vector<pair<int,int>> tasks;int S=M*M;
    for(int a=max(L,S-(N-1)*CAP);a<=min(CAP,S/N);a++)
        for(int b=max(a,S-a-(N-2)*CAP);b<=min(CAP,(S-a)/(N-1));b++)tasks.emplace_back(a,b);
    return tasks;
}
void write_shard(const string&p,const Count&c){
    assert(c.bal==c.impossible+c.splits+c.exact&&c.bad.size()==c.impossible+c.nonimpossible);
    string tmp=p+".tmp";ofstream out(tmp);assert(out.good());
    out<<c.bal<<' '<<c.impossible<<' '<<c.nonimpossible<<' '<<c.splits<<' '<<c.exact<<' '<<c.nodes<<'\n';
    for(auto&v:c.bad){for(auto a:v)out<<a<<' ';out<<'\n';}out.close();assert(out.good());assert(rename(tmp.c_str(),p.c_str())==0);
}
Count read_shard(const string&p){
    Count c;ifstream in(p);assert(in.good());assert(bool(in>>c.bal>>c.impossible>>c.nonimpossible>>c.splits>>c.exact>>c.nodes));Tuple x;
    while(in>>x[0]){for(int i=1;i<N;i++)assert(bool(in>>x[i]));c.bad.push_back(x);}
    assert(in.eof()&&c.bal==c.impossible+c.splits+c.exact&&c.bad.size()==c.impossible+c.nonimpossible);return c;
}
int main(int argc,char**argv){
    // Usage: ./forest9 [minimum] [m] [workers] [seconds to start shards]
    // Rerun the same layer until COMPLETE. Each fully exhausted prefix shard is
    // committed by atomic rename; no partially processed shard contributes.
    int l=argc>1?stoi(argv[1]):68,m=argc>2?stoi(argv[2]):25,workers=argc>3?stoi(argv[3]):4,budget=argc>4?stoi(argv[4]):18;
    assert(l==68&&m>=25&&m<=63&&workers>=1&&budget>=1);auto begin=chrono::steady_clock::now();setup(m,l);
    auto all=task_list();filesystem::create_directories(directory());vector<pair<int,int>> todo;
    for(auto [a,b]:all)if(!filesystem::exists(path_for(a,b)))todo.emplace_back(a,b);
    atomic<size_t> next{0};vector<thread> threads;
    for(int w=0;w<workers;w++)threads.emplace_back([&](){
        for(;;){if(chrono::duration<double>(chrono::steady_clock::now()-begin).count()>=budget)break;size_t i=next++;if(i>=todo.size())break;
            auto [a,b]=todo[i];Tuple x{};x[0]=a;x[1]=b;Count c;enum_bal(2,b,M*M-a-b,CAP,x,c);write_shard(path_for(a,b),c);
        }
    });for(auto&t:threads)t.join();
    size_t complete=0;Count c;for(auto [a,b]:all){string p=path_for(a,b);if(!filesystem::exists(p))continue;complete++;Count s=read_shard(p);accumulate(c,s);}
    if(complete!=all.size()){
        cout<<"PARTIAL m="<<M<<" shards="<<complete<<"/"<<all.size()<<" balanced="<<c.bal<<" impossible="<<c.impossible<<" nonimpossible="<<c.nonimpossible<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;return 0;
    }
    vector<Tuple> previous;if((M-1)*(M-1)>=N*L){ifstream in("bad-"+to_string(L)+"-"+to_string(M-1)+".txt");assert(in.good());Tuple x;while(in>>x[0]){for(int i=1;i<N;i++)assert(bool(in>>x[i]));previous.push_back(x);}assert(in.eof());}
    unordered_set<Tuple,Hash> seen;for(Tuple y:previous)for(int i=0;i<N;i++){
        Tuple z=y;z[i]+=2*M-1;sort(z.begin(),z.end());if(z[N-1]<=CAP||!seen.insert(z).second)continue;++c.ext;classify(z,c);
    }
    sort(c.bad.begin(),c.bad.end());assert(adjacent_find(c.bad.begin(),c.bad.end())==c.bad.end());assert(c.bal+c.ext==c.impossible+c.splits+c.exact&&c.bad.size()==c.impossible+c.nonimpossible);
    int largestmin=0;for(auto&v:c.bad)largestmin=max(largestmin,int(v[0]));
    string outpath="bad-"+to_string(L)+"-"+to_string(M)+".txt",tmp=outpath+".tmp";ofstream out(tmp);assert(out.good());for(auto&v:c.bad){for(auto a:v)out<<a<<' ';out<<'\n';}out.close();assert(out.good());assert(rename(tmp.c_str(),outpath.c_str())==0);
    cout<<"COMPLETE m="<<M<<" shards="<<complete<<" balanced="<<c.bal<<" ext="<<c.ext<<" split="<<c.splits<<" exact="<<c.exact<<" nodes="<<c.nodes<<" impossible="<<c.impossible<<" nonimpossible="<<c.nonimpossible<<" maxmin="<<largestmin<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;
}
