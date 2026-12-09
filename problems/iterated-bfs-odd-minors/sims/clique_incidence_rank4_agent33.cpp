// Exact centroid-mask certificate for M_4=12 (C++17, no external dependencies).
// See ../im-results/clique-incidence-rank-five-agent33.md for necessary conditions.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=11,A=6,B=4;
int s,full,w[5],a[5][5],p[11];
vector<int> masks;
uint64_t nodes=0,passed=0,leaves=0;
int pop(int x){return __builtin_popcount(unsigned(x));}
// Incidence cap in sharp rank 3; the h=7 refinement is proved analytically.
int cap(int h){return min(2*(h-B),h==7?5:h);}
// Necessary feasibility of D != empty: all vertices of C\D lie in one
// qualifying second-layer component, whose maximum-clique parents are selected
// from masks meeting D in at most one vertex. D=empty is only a harmless
// relaxation for the empty parent mask, which every nonempty D also covers.
bool feasible(int d){
    int good[N],e=0,t[5]={};
    for(int m:p) if(pop(m&d)<=1){
        good[e++]=m;
        for(int i=0;i<s;i++) t[i]+=(m>>i)&1;
    }
    if(e<A)return false;
    int mx=0;
    for(int h=A;h<=e;h++)mx=max(mx,e-h+cap(h));
    for(int i=0;i<s;i++)if(!(d>>i&1)&&t[i]>mx)return false;
    for(int sel=0;sel<(1<<e);sel++){
        int h=pop(sel);if(h<A)continue;
        bool ok=true;
        for(int i=0;i<s&&ok;i++)if(!(d>>i&1)){
            int ti=0;
            for(int j=0;j<e;j++)if(sel>>j&1)ti+=(good[j]>>i)&1;
            if(ti>cap(h)||max(ti,h-ti)<B)ok=false;
        }
        if(ok)return true;
    }
    return false;
}
void check(){
    ++leaves;
    for(int i=0;i<s;i++)if(w[i]<A)return;
    for(int i=0;i<s;i++)for(int j=0;j<s;j++)if(i!=j){
        int k=a[min(i,j)][max(i,j)];
        if(k>N-A||max(k,w[i]-k)<B||k>2*w[i]-2*B)return;
    }
    // Every proper mask occurring is included in a feasible outside-root mask.
    // If a smaller mask is already covered by a feasible superset, no need to
    // test its feasibility: all of its subsets are covered too.
    uint32_t covered=0;
    for(int d:masks){
        if((covered>>d)&1u)continue;
        if(!feasible(d))continue;
        for(int m=d;;m=(m-1)&d){covered|=1u<<m;if(m==0)break;}
    }
    for(int m:p)if(m!=full&&!(covered>>m&1u))return;
    ++passed;
    assert(s==5);
    // All survivors must be exactly the residual pattern, up to relabeling.
    vector<int> got(p,p+N);sort(got.begin(),got.end());
    int perm[5]={0,1,2,3,4};bool match=false;
    do{
        const int x=1<<perm[0],a=1<<perm[1],b=1<<perm[2],c=1<<perm[3],d=1<<perm[4];
        vector<int> want={full,x|a|b,x|a|b,x|a|b,x|c|d,x|c|d,x|c|d,a|c,a|d,b|c,b|d};
        sort(want.begin(),want.end());if(want==got){match=true;break;}
    }while(next_permutation(perm,perm+5));
    assert(match);
    cout<<"survivor:";for(int m:p)cout<<' '<<m;cout<<" incidences:";for(int i=0;i<s;i++)cout<<' '<<w[i];cout<<'\n';
}
void add(int m,int sign){
    for(int i=0;i<s;i++)if(m>>i&1){
        w[i]+=sign;
        for(int j=i+1;j<s;j++)if(m>>j&1)a[i][j]+=sign;
    }
}
void rec(int k,int start){
    ++nodes;int rem=N-k;
    for(int i=0;i<s;i++)if(w[i]+rem<A)return;
    int deficit=0;for(int i=0;i<s;i++)deficit+=max(0,A-w[i]);
    if(rem&&deficit>rem*pop(masks[start]))return;
    if(k==N){check();return;}
    for(int i=start;i<int(masks.size());i++){
        int m=masks[i];bool ok=true;
        for(int j=0;j<s&&ok;j++)if(m>>j&1)for(int l=j+1;l<s;l++)
            if((m>>l&1)&&a[j][l]>=N-A){ok=false;break;}
        if(!ok)continue;
        p[k]=m;add(m,1);rec(k+1,i);add(m,-1);
    }
}
int main(){
    const uint64_t expected_nodes[]={1332,245968,25624526};
    const uint64_t expected_leaves[]={148,30265,4012928};
    for(s=3;s<=5;s++){
        full=(1<<s)-1;masks.clear();for(int i=0;i<full;i++)masks.push_back(i);
        sort(masks.begin(),masks.end(),[](int a,int b){int x=pop(a),y=pop(b);return x!=y?x>y:a<b;});
        nodes=passed=leaves=0;int k=0;
        // C is maximum iff s=5; exactly one full mask in that case.
        if(s==5){p[k++]=full;add(full,1);}
        // Fix a largest proper mask to the lexically least mask of its size
        // by a permutation of centroid labels. Sort all remaining masks.
        for(int j=0;j<s;j++){
            int m=(1<<j)-1;int i=int(find(masks.begin(),masks.end(),m)-masks.begin());
            assert(i<int(masks.size()));p[k]=m;add(m,1);rec(k+1,i);add(m,-1);
        }
        if(s==5)add(full,-1);
        cout<<"s="<<s<<" nodes="<<nodes<<" leaves="<<leaves<<" survivors="<<passed<<'\n';
        assert(nodes==expected_nodes[s-3]&&leaves==expected_leaves[s-3]);
        assert(passed==uint64_t(s==5?3:0));
    }
    cout<<"PASS: every surviving profile is analytically excluded\n";
}
