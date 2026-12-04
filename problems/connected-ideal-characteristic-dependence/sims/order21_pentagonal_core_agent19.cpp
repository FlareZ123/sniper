// Exhaustive order-21 pentagonal disk-core exclusion. g++ -O3 -std=c++17
// Arguments optional minimum and maximum boundary lengths, default 12 16.
// All graph labels 0..4 are singular C5; boundary labels 5..5+B-1;
// the K=16-B remaining vertices are interior. No isomorphism oracle.
#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;
using L=uint64_t;
int B,K,N=21;
vector<int>w;
long long words,basegood,choices,complete,maskcount,searchcalls;
map<int,long long> hist;
int pc(U x){return __builtin_popcount(x);}
int ix(U x){return __builtin_ctz(x);}
bool fns(const vector<U>& A){
    for(int i=0;i<(int)A.size();i++)for(int j=i+1;j<(int)A.size();j++){
        U c=A[i]&A[j];
        if(A[i]>>j&1){
            for(U t=c;t;t&=t-1)if(A[ix(t)]&c)return false;
        }else{
            if(pc(c)>2)return false;
            if(pc(c)==2&&!(A[ix(c)]&c))return false;
        }
    }
    return true;
}
void add(vector<U>&A,int i,int j){A[i]|=1u<<j;A[j]|=1u<<i;}
void del(vector<U>&A,int i,int j){A[i]&=~(1u<<j);A[j]&=~(1u<<i);}
struct Mask{U m;L cover;};
vector<pair<int,int>>edges;
vector<int>need,chosen;
vector<Mask>masks;
vector<U>baseA;
[[noreturn]] void report(const vector<U>&A){
    cout<<"WITNESS B="<<B<<" K="<<K<<" word=";
    for(int l:w)cout<<l;
    cout<<"\n";
    for(U a:A)cout<<a<<" ";
    cout<<"\n";
    exit(1);
}
// All interior-interior edges, then exact incidence and Euler checks.
void interior_finish(int j,vector<U>&A,const vector<pair<int,int>>&ep){
    if(j==(int)ep.size()){
        if(!fns(A))return;
        int n=A.size(),e=0,t=0;
        for(int i=0;i<n;i++)for(int h=i+1;h<n;h++)if(A[i]>>h&1){
            int c=pc(A[i]&A[h]);
            if(c!=((i<5&&h<5)?3:2))return;
            e++;t+=c;
        }
        if(n-e+t/3!=1)return;
        report(A);
    }
    interior_finish(j+1,A,ep);
    auto[u,v]=ep[j];add(A,u,v);
    interior_finish(j+1,A,ep);del(A,u,v);
}
void finish(){
    complete++;
    vector<U>A=baseA;A.resize(N);
    for(int i=0;i<K;i++){
        for(U t=masks[chosen[i]].m;t;t&=t-1)add(A,5+B+i,ix(t)+5);
    }
    vector<pair<int,int>>ep;
    for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)
        if(pc(masks[chosen[i]].m&masks[chosen[j]].m)<=2)
            ep.emplace_back(5+B+i,5+B+j);
    interior_finish(0,A,ep);
}
// Enumerate all multisets of K masks in canonical nondecreasing order.
void select_masks(int depth,int low,vector<int>&needNow){
    searchcalls++;
    if(depth==K){
        if(all_of(needNow.begin(),needNow.end(),[](int x){return x==0;}))finish();
        return;
    }
    for(int v:needNow)if(v>K-depth)return;
    for(int mi=low;mi<(int)masks.size();mi++){
        L c=masks[mi].cover;bool ok=true;
        for(int i=0;i<(int)needNow.size();i++)if((c>>i&1)&&!needNow[i]){
            ok=false;break;
        }
        if(!ok)continue;
        for(int i=0;i<(int)needNow.size();i++)if(c>>i&1)needNow[i]--;
        chosen.push_back(mi);select_masks(depth+1,mi,needNow);chosen.pop_back();
        for(int i=0;i<(int)needNow.size();i++)if(c>>i&1)needNow[i]++;
    }
}
void interior(const vector<U>&A,int h){
    choices++;
    if(!fns(A))return;
    int baseN=A.size(),sumneed=0;
    edges.clear();need.clear();
    for(int i=0;i<baseN;i++)for(int j=i+1;j<baseN;j++)if(A[i]>>j&1){
        int c=pc(A[i]&A[j]),target=(i<5&&j<5)?3:2;
        if(c>target)return;
        if(i<5||j<5){if(c!=target)return;}
        else if(c<target){
            edges.emplace_back(i-5,j-5);need.push_back(target-c);sumneed+=target-c;
        }
    }
    basegood++;hist[h]++;
    if(K==0){if(!sumneed)report(A);return;}
    // For one interior vertex every neighbor is on a triangle through it;
    // hence its mask is exactly the union of deficit-edge endpoints.
    if(K==1){
        U m=0;
        for(int e=0;e<(int)edges.size();e++){
            if(need[e]!=1)return;
            auto[i,j]=edges[e];m|=1u<<i|1u<<j;
        }
        if(pc(m)<5)return;
        vector<U>AA=A;AA.push_back(0);
        for(U t=m;t;t&=t-1)add(AA,5+B,5+ix(t));
        interior_finish(0,AA,{});
        return;
    }
    // Necessary and sufficient one-vertex extension tests, plus incidence
    // upper bounds. Other interior vertices can only add triangles.
    masks.clear();
    for(U m=0;m<(1u<<B);m++){
        int b=pc(m);if(b<max(0,6-K)||b>10)continue;
        bool good=true;
        for(int i=0;i<B&&good;i++)if(m>>i&1){
            U cn=(A[5+i]>>5)&m;
            if(pc(cn)>2){good=false;break;}
            for(U t=cn;t;t&=t-1)if((A[5+ix(t)]>>5)&cn){
                good=false;break;
            }
        }
        if(!good)continue;
        for(int i=0;i<baseN&&good;i++){
            U c=(A[i]>>5)&m;int cnt=pc(c);
            bool adj=i>=5&&(m>>(i-5)&1);
            if(!adj&&(cnt>2||(cnt==2&&!((A[5+ix(c)]>>5)&c))))good=false;
        }
        if(!good)continue;
        for(int i=0;i<B&&good;i++)if(m>>i&1)
            for(int j=i+1;j<B;j++)if(m>>j&1){
                U c=A[5+i]&A[5+j];
                if(A[5+i]>>(5+j)&1){
                    if(pc(c)>=2){good=false;break;}
                }else if(pc(c)>=2||(pc(c)==1&&!(c&(m<<5)))){
                    good=false;break;
                }
            }
        if(!good)continue;
        L cov=0;
        for(int e=0;e<(int)edges.size();e++){
            auto[i,j]=edges[e];
            if((m>>i&1)&&(m>>j&1))cov|=1ull<<e;
        }
        masks.push_back({m,cov});
    }
    maskcount+=masks.size();
    if(masks.empty())return;
    baseA=A;chosen.clear();vector<int>nn=need;select_masks(0,0,nn);
}
bool crossing(pair<int,int>a,pair<int,int>b){
    auto[i,j]=a;auto[k,l]=b;
    return (i<k&&k<j&&j<l)||(k<i&&i<l&&l<j);
}
void chordrec(vector<U>&A,const vector<pair<int,int>>&opts,int j,vector<pair<int,int>>&take){
    int h=take.size();
    if(h>3*K+B-3)return;
    if(K==0&&h+(int)opts.size()-j<B-3)return;
    if(j==(int)opts.size()){
        if(K==0&&h!=B-3)return;
        interior(A,h);return;
    }
    chordrec(A,opts,j+1,take);
    auto p=opts[j];
    for(auto q:take)if(crossing(p,q))return;
    take.push_back(p);add(A,p.first,p.second);
    chordrec(A,opts,j+1,take);
    del(A,p.first,p.second);take.pop_back();
}
void process(){
    for(int i=0;i<B;i++)if(w[i]+w[(i+1)%B]+w[(i+2)%B]>4)return;
    // Lexicographically least cyclic rotation.
    for(int i=1;i<B;i++)for(int j=0;j<B;j++){
        if(w[(i+j)%B]<w[j])return;
        if(w[(i+j)%B]>w[j])break;
    }
    int a[5]={},s[5]={},p=0;
    vector<int>ar(B);vector<U>A(5+B);
    for(int i=0;i<5;i++)add(A,i,(i+1)%5);
    for(int i=0;i<B;i++){
        int l=w[i];
        if(l==2&&++a[(p+1)%5]>1)return;
        if(l==0)s[p%5]++;
        for(int j=0;j<=l;j++){
            ar[i]|=1<<((p+j)%5);add(A,5+i,(p+j)%5);
        }
        add(A,5+i,5+(i+1)%B);p+=l;
    }
    int dd=0;
    for(int i=0;i<5;i++){
        int d=8-a[i]+s[i];
        if(d>9)return;
        dd+=(d-5)*(d-6)/2;
    }
    if(dd>20)return;
    words++;
    vector<pair<int,int>>opts;
    for(int i=0;i<B;i++)for(int j=i+1;j<B;j++){
        if(A[5+i]>>(5+j)&1)continue;
        int m=ar[i]|(((ar[i]<<1)|(ar[i]>>4))&31)|(((ar[i]>>1)|(ar[i]<<4))&31);
        if(!(m&ar[j]))opts.emplace_back(5+i,5+j);
    }
    vector<pair<int,int>>take;chordrec(A,opts,0,take);
}
void rec(int i,int rem){
    if(rem<0||rem>2*(B-i))return;
    if(i==B){if(rem==0)process();return;}
    for(int l=0;l<=2;l++){
        if(i>=2&&w[i-1]+w[i-2]+l>4)continue;
        w[i]=l;rec(i+1,rem-l);
    }
}
int main(int argc,char**argv){
    int start=argc>1?atoi(argv[1]):12,end=argc>2?atoi(argv[2]):16;
    for(B=start;B<=end;B++){
        K=N-5-B;w.resize(B);
        words=basegood=choices=complete=maskcount=searchcalls=0;hist.clear();
        rec(0,15);
        cout<<"B="<<B<<" K="<<K<<" words="<<words<<" chord sets="<<choices
            <<" basegood="<<basegood<<" masks="<<maskcount<<" recursive="<<searchcalls
            <<" complete="<<complete<<" hist=";
        for(auto[k,v]:hist)cout<<k<<":"<<v<<",";
        cout<<endl;
    }
}
