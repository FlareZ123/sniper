// Independent exact diagnostic for the deficit-record correction theorem.
// g++ -O3 -std=c++17 check_sparse_agent1.cpp -o check_sparse && ./check_sparse
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using V=vector<int>;

// Literal finite street, not based on counts/records/corrections.
bool literal(const V&a,const V&r){
    int n=a.size(); uint64_t H=(uint64_t(1)<<n)-1;
    for(int i=0;i<n;++i){
        int p=0;
        for(int j=a[i];j>=max(1,a[i]-r[i]);--j)
            if(H>>(j-1)&1){p=j;break;}
        if(!p) for(int j=a[i]+1;j<=n;++j)
            if(H>>(j-1)&1){p=j;break;}
        if(!p)return false;
        H^=uint64_t(1)<<(p-1);
    }
    return true;
}

// Earliest maximum of the deficit of a histogram; p=0 is the sentinel.
int firstmax(const V&c,int A){
    int p=0,best=0,d=0;
    for(int j=1;j<=A;++j){d+=1-c[j];if(d>best){best=d;p=j;}}
    return p;
}
int effective(const V&c,int A,int r){
    int p=firstmax(c,A);
    return p>=max(1,A-r)?p:A;
}
V deficits(const V&a,int m){
    int n=a.size();V c(n+1),d(n+1);
    for(int i=0;i<m;++i)++c[a[i]];
    for(int j=1;j<=n;++j)d[j]=d[j-1]+1-c[j];
    return d;
}

// Static formula, scanning only original preferences and prefix counts.
// It never searches for an actual parking outcome.
bool correction(const V&a,const V&r){
    int n=a.size();V c(n+1);
    for(int i=0;i<n;++i){
        int w=r[i]?effective(c,a[i],r[i]):a[i];
        assert(1<=w && w<=a[i]);
        ++c[w];
    }
    int d=0;
    for(int j=1;j<=n;++j){d+=1-c[j];if(d>0)return false;}
    return true;
}

// Direct one-positive criterion: use three ranges of maxima, not a
// corrected word, free set or outcome. d is the residual full deficit,
// D is the prefix deficit before the last special car.
bool residual_test(const V&d,const V&D,int A,int r){
    int n=d.size()-1,L=n+1,R=-1;
    for(int j=0;j<=n;++j){
        if(d[j]>1)return false;
        if(d[j]>0){L=min(L,j);R=max(R,j);}
    }
    if(R<0)return true;
    int b=max(1,A-r);
    if(b>L||R>=A)return false;
    int lo=*max_element(D.begin(),D.begin()+b);
    int mid=*max_element(D.begin()+b,D.begin()+L+1);
    int hi=*max_element(D.begin()+L+1,D.begin()+A+1);
    return lo<mid && hi<=mid;
}

bool sparse_direct(const V&a,const V&r,const V&idx){
    int n=a.size();V d=deficits(a,n);
    if(idx.empty())return *max_element(d.begin(),d.end())<=0;
    if(idx.size()==1){int i=idx[0];return residual_test(d,deficits(a,i),a[i],r[i]);}
    assert(idx.size()==2);
    int i=idx[0],k=idx[1];V c(n+1);
    for(int h=0;h<i;++h)++c[a[h]];
    int w=effective(c,a[i],r[i]);
    V D=deficits(a,k);
    for(int j=w;j<a[i];++j){--d[j];--D[j];}
    return residual_test(d,D,a[k],r[k]);
}

struct Stats{uint64_t all=0,yes=0,sparse=0,sparse_yes=0,one=0,two=0;};
void check(const V&a,const V&r,Stats&st){
    bool s=literal(a,r),t=correction(a,r);
    if(s!=t){cerr<<"general mismatch\n";abort();}
    ++st.all;st.yes+=s;
    V idx;
    for(int i=0;i<(int)r.size();++i)if(r[i])idx.push_back(i);
    if(idx.size()<=2){
        if(sparse_direct(a,r,idx)!=s){cerr<<"sparse mismatch\n";abort();}
        ++st.sparse;st.sparse_yes+=s;st.one+=idx.size()==1;st.two+=idx.size()==2;
    }
}
void each_budget(const V&a,V&r,int i,Stats&st){
    if(i==(int)a.size()){check(a,r,st);return;}
    for(r[i]=0;r[i]<=i;++r[i])each_budget(a,r,i+1,st);
}
void each_word(V&a,V&r,int i,Stats&st){
    if(i==(int)a.size()){each_budget(a,r,0,st);return;}
    for(a[i]=1;a[i]<=(int)a.size();++a[i])each_word(a,r,i+1,st);
}
void report(const char*label,int n,const Stats&st){
    cout<<label<<" n="<<n<<" pairs="<<st.all<<" successes="<<st.yes<<" sparse="<<st.sparse<<" sparse_successes="<<st.sparse_yes<<" exactly_one="<<st.one<<" exactly_two="<<st.two<<endl;
}
int main(){
    Stats total;
    for(int n=1;n<=6;++n){V a(n),r(n);Stats st;each_word(a,r,0,st);report("exhaustive",n,st);
        total.all+=st.all;total.yes+=st.yes;total.sparse+=st.sparse;total.sparse_yes+=st.sparse_yes;total.one+=st.one;total.two+=st.two;}
    report("exhaustive-total",6,total);
    mt19937 gen(261020267);Stats random;
    for(int trial=0;trial<100000;++trial){
        int n=7+gen()%54;V a(n),r(n);
        for(int i=0;i<n;++i){a[i]=1+gen()%n;r[i]=trial%2?gen()%(i+1):0;}
        if(trial%2==0){for(int k=0;k<trial%6/2;++k){int i=1+gen()%(n-1);r[i]=1+gen()%i;}}
        check(a,r,random);
    }
    report("seeded-random",60,random);
    cout<<"PASS"<<endl;
}
