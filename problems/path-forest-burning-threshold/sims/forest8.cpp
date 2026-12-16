#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Tuple=array<uint16_t,8>;
struct Hash { size_t operator()(Tuple const&x)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto a:x) h=(h^a)*0xbf58476d1ce4e5b9ULL;return h^(h>>32);} };
int N=8,L=56,M=22,S=0,CAP=0;uint64_t balanced=0,ext=0,impossible=0,nonimpossible=0,splits=0,exact=0,dfs_nodes=0;vector<int> B;vector<vector<vector<Mask>>> masks;vector<uint8_t> split2,split3,split4;
vector<Tuple> bad;
inline int sumtop(int m,int t){return t*(2*m-t);}
int bmin(int m,int l){for(int k=1+(l%2==0);k<=m;k+=2)if(sumtop(m,k)>=l)return k;return m+2;}
// All split certificates use a consecutive suffix of the odd weights. A k-tuple
// in the table has a verified exact partition of that suffix into its k sums.
void make_split(int k,vector<uint8_t>&tab){
    const int d=CAP+1;int dim=k-1;size_t sz=1,full=1;for(int i=0;i<dim;i++)sz*=d;for(int i=0;i<k;i++)full*=d;
    tab.assign(full,0);vector<uint8_t> prev(sz),cur(sz);vector<size_t> active{0},next;prev[0]=1;int total=0;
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
            if(ok&&rem>=last&&rem<=CAP)tab[a+rem*sz]=1;
        }
    }
}
inline bool split_cert(const Tuple&x){
    // Complement has at most seven paths of minimum >=56; by published L_7
    // (and L_j<=56 for j<7), it is burnable with the remaining initial weights.
    for(int i=0;i<N;i++){int v=x[i];for(int t=1;t<=M&&sumtop(M,t)<=v;t++)if(sumtop(M,t)==v)return true;}
    const size_t d=CAP+1,d2=d*d,d3=d2*d;
    for(int j=1;j<N&&x[j]<=CAP;j++)for(int i=0;i<j;i++)if(split2[x[i]+d*x[j]])return true;
    for(int k=2;k<N&&x[k]<=CAP;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++)if(split3[x[i]+d*x[j]+d2*x[k]])return true;
    for(int h=3;h<N&&x[h]<=CAP;h++)for(int k=2;k<h;k++)for(int j=1;j<k;j++)for(int i=0;i<j;i++)if(split4[x[i]+d*x[j]+d2*x[k]+d3*x[h]])return true;
    return false;
}
void subgen(int idx,int sum,int cnt,Mask mask){
    if(sum>CAP)return;
    if(sum>=L){if((int)masks[sum].size()<=cnt)masks[sum].resize(cnt+1);masks[sum][cnt].push_back(mask);}
    for(int i=idx;i<M;i++){int ns=sum+2*i+1;if(ns>CAP)break;subgen(i+1,ns,cnt+1,mask|(Mask(1)<<i));}
}
bool subset_sum(Mask avail,int t){
    vector<uint64_t> dp(t/64+1);dp[0]=1;
    while(avail){int i=__builtin_ctzll(avail);avail&=avail-1;int w=2*i+1;if(w>t)continue;int q=w/64,r=w%64;for(int j=t/64;j>=q;j--){uint64_t a=dp[j-q]<<r;if(r&&j>q)a|=dp[j-q-1]>>(64-r);dp[j]|=a;}}
    return (dp[t/64]>>(t%64))&1;
}
bool search(Mask,const uint16_t*,int);
bool gen_large(Mask avail,Mask choices,int target,int cnt,const uint16_t* rem,int n){
    if(cnt==0)return target==0&&search(avail,rem,n);
    if(target<=0||__builtin_popcountll(choices)<cnt)return false;
    Mask low=choices,high=choices;int lo=0,hi=0;
    for(int i=0;i<cnt;i++){int a=__builtin_ctzll(low),b=63-__builtin_clzll(high);lo+=2*a+1;hi+=2*b+1;low&=low-1;high^=Mask(1)<<b;}
    if(target<lo||target>hi)return false;
    while(choices){int a=63-__builtin_clzll(choices);Mask bit=Mask(1)<<a;choices^=bit;int w=2*a+1;if(w<=target&&gen_large(avail^bit,choices,target-w,cnt-1,rem,n))return true;if(__builtin_popcountll(choices)<cnt)break;}
    return false;
}
bool search(Mask avail,const uint16_t*x,int n){
    ++dfs_nodes;if(n<=1)return true;if(n==2)return subset_sum(avail,x[0]);
    int cnt=__builtin_popcountll(avail);if(cnt<n)return false;
    int ps[65]={},ss[65]={},r=0;Mask a=avail;while(a){int i=63-__builtin_clzll(a);a^=Mask(1)<<i;ps[r+1]=ps[r]+2*i+1;r++;}for(int j=0;j<=cnt;j++)ss[j]=ps[cnt]-ps[cnt-j];
    int minc[8],maxc[8],sm=0,sx=0;
    for(int i=0;i<n;i++){
        int k=1+(x[i]%2==0);while(k<=cnt&&ps[k]<x[i])k+=2;if(k>cnt||ss[k]>x[i])return false;
        minc[i]=k;sm+=k;
        while(k+2<=cnt&&ss[k+2]<=x[i])k+=2;maxc[i]=k;sx+=k;
    }
    if(sm>cnt||sx<cnt)return false;
    int t=x[0],lo=max(minc[0],cnt-(sx-maxc[0])),hi=min(maxc[0],cnt-(sm-minc[0]));
    if((lo-t)%2)lo++;if((hi-t)%2)hi--;if(lo>hi)return false;
    int mid=lo;double avg=double(ps[cnt])/cnt;for(int k=lo;k<=hi;k+=2)if(abs(k-t/avg)<abs(mid-t/avg))mid=k;
    for(int delta=0;delta<=hi-lo;delta+=2)for(int sign: {1,-1}){
        if(!delta&&sign<0)continue;int k=mid+sign*delta;if(k<lo||k>hi)continue;
        if(t<=CAP){if(k>=(int)masks[t].size())continue;for(Mask sub:masks[t][k])if((sub&avail)==sub&&search(avail^sub,x+1,n-1))return true;}
        else if(gen_large(avail,avail,t,k,x+1,n-1))return true;
    }
    return false;
}
void classify(const Tuple&x){
    int c=0;for(int i=0;i<N;i++){c+=B[x[i]];if(c>M){++impossible;bad.push_back(x);return;}}
    if(split_cert(x)){++splits;return;}
    ++exact;uint64_t before=dfs_nodes;
    if(!search((Mask(1)<<M)-1,x.data(),N)){++nonimpossible;bad.push_back(x);cerr<<"NONIMPOSSIBLE m="<<M<<":";for(int v:x)cerr<<" "<<v;cerr<<" nodes="<<dfs_nodes-before<<"\n";}
}
void enum_bal(int idx,int lo,int rem,int cap,Tuple &x){
    if(idx==N-1){if(rem>=lo&&rem<=cap){x[idx]=rem;++balanced;classify(x);}return;}
    int hi=min(cap,rem/(N-idx));lo=max(lo,rem-(N-idx-1)*cap);for(int a=lo;a<=hi;a++){x[idx]=a;enum_bal(idx+1,a,rem-a,cap,x);}
}
int main(int argc,char**argv){
    if(argc>1)L=stoi(argv[1]);int end=argc>2?stoi(argv[2]):31;int start=1;while(start*start<N*L)start++; if(argc>3){start=stoi(argv[3]);ifstream in("bad-"+to_string(L)+"-"+to_string(start-1)+".txt");assert(in.good());Tuple x;while(in>>x[0]){for(int i=1;i<N;i++)assert(bool(in>>x[i]));bad.push_back(x);}}
    for(M=start;M<=end;M++){
        auto begin=chrono::steady_clock::now();S=M*M;CAP=L+2*M-2;
        vector<Tuple> previous=move(bad);bad.clear();
        B.resize(S+1);for(int i=1;i<=S;i++)B[i]=bmin(M,i);
        masks.clear();masks.resize(CAP+1);subgen(0,0,0,0);
        make_split(2,split2);make_split(3,split3);make_split(4,split4);
        balanced=ext=impossible=nonimpossible=splits=exact=dfs_nodes=0;
        Tuple x{};enum_bal(0,L,S,CAP,x);
        unordered_set<Tuple,Hash> seen;for(Tuple y:previous)for(int i=0;i<N;i++){
            Tuple z=y;z[i]+=2*M-1;sort(z.begin(),z.end());if(z[N-1]<=CAP||!seen.insert(z).second)continue;++ext;classify(z);
        }
        sort(bad.begin(),bad.end());assert(adjacent_find(bad.begin(),bad.end())==bad.end());
        int largestmin=0;for(auto&v:bad)largestmin=max(largestmin,int(v[0]));
        cout<<"m="<<M<<" balanced="<<balanced<<" ext="<<ext<<" split="<<splits<<" exact="<<exact<<" nodes="<<dfs_nodes<<" impossible="<<impossible<<" nonimpossible="<<nonimpossible<<" maxmin="<<largestmin<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;
        ofstream out("bad-"+to_string(L)+"-"+to_string(M)+".txt");for(auto&v:bad){for(auto a:v)out<<a<<' ';out<<'\n';}
        if(bad.empty()&&M*M>=N*(L+2*M-1))break;
    }
}
