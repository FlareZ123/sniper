// Independent legal-move reachability DP. No signed-arm or cut assumptions.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using A = array<int,8>;
uint64_t C[40][9];
vector<vector<int8_t>> memo;
int m, T;
uint64_t calls, cached, moves, top, failures;
uint64_t rankc(const A& a) {
    uint64_t z=0; int p=0;
    for(int j=0;j<m-1;++j){p+=a[j]; z+=C[p+j][j+1];}
    return z;
}
bool reaches(A& a,int t) {
    ++calls;
    auto r=rankc(a);
    assert(r<memo[t].size());
    int8_t& v=memo[t][r];
    if(v){++cached; return v==1;}
    int support=0;
    for(int j=0;j<m;++j) support+=a[j]>0;
    if(support==1){v=1;return true;}
    for(int j=0;j<m;++j) if(a[j]>=2) {
        a[j]-=2;
        for(int k: {(j+1)%m,(j+m-1)%m}) {
            ++moves; ++a[k];
            bool good=reaches(a,t-1);
            --a[k];
            if(good){a[j]+=2;v=1;return true;}
        }
        a[j]+=2;
    }
    v=-1;return false;
}
bool expected_bad(const A& a, int t) {
    if(t!=T-1)return false;
    for(int j=0;j<m;++j){
        int k=(j+m/2)%m;
        if(a[j]==1 && a[k]==T-2)return true;
        if(m==4 && a[j]==3 && a[k]==3)return true;
    }
    return false;
}
void enumerate(A& a,int j,int rem,int t) {
    if(j==m-1){
        a[j]=rem;++top;
        bool bad=!reaches(a,t);failures+=bad;
        if(bad!=expected_bad(a,t)){
            cerr<<"MISMATCH C"<<m<<" total="<<t<<":";
            for(int k=0;k<m;++k)cerr<<' '<<a[k];
            cerr<<" actual bad="<<bad<<'\n';exit(1);
        }
        return;
    }
    for(int k=0;k<=rem;++k){a[j]=k;enumerate(a,j+1,rem-k,t);}
}
int main(){
    for(int i=0;i<40;++i){C[i][0]=1;for(int j=1;j<=8&&j<=i;++j)C[i][j]=(i?C[i-1][j]+C[i-1][j-1]:0);}
    for(int n=2;n<=4;++n){
        m=2*n;T=(1<<(n+1))-1;memo.clear();memo.resize(T+1);
        for(int t=0;t<=T;++t)memo[t].resize(C[t+m-1][m-1]);
        calls=cached=moves=0;A a{};
        for(int t:{T,T-1}){
            top=failures=0;enumerate(a,0,t,t);
            assert(top==C[t+m-1][m-1]);
            cout<<"C"<<m<<" total="<<t<<" configs="<<top<<" failures="<<failures<<" exact classification PASS"<<endl;
        }
        uint64_t yes=0,no=0;for(auto& row:memo)for(auto x:row){yes+=x==1;no+=x==-1;}
        cout<<"  calls="<<calls<<" memo_hits="<<cached<<" moves="<<moves<<" yes="<<yes<<" no="<<no<<endl;
    }
}
