// Exact continuous-phase certificate for A82's degree-spectrum theorem.
// C++17, GNU/Clang signed __int128; no floating-point arithmetic.
// The analytic finite-pattern and affine-grid reductions are in the manuscript.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <map>
#include <set>
#include <vector>
using namespace std;
using I=int64_t;using W=__int128_t;
const I L=6*232792560LL; // lcm(1,...,22)=232792560
// Coefficients and evaluations are bounded in the manuscript.
struct Aff{I a,b;I mid()const{return 2*a+b;}};
bool lessA(Aff x,Aff y){return x.mid()<y.mid();}
struct Poly{I c=0,b=0,a=0;};
Poly operator+(Poly x,Poly y){return {x.c+y.c,x.b+y.b,x.a+y.a};}
Poly operator-(Poly x,Poly y){return {x.c-y.c,x.b-y.b,x.a-y.a};}
Poly cut(Aff x,I j){ // 2*L*x*(T-x), T=j+u, 0<=u<=1.
    return {2*L*x.a*(j-x.a),2*L*(x.a*(1-x.b)+x.b*(j-x.a)),2*L*x.b*(1-x.b)};
}
struct Pattern{vector<int> v;int g,cap;I pen;};
vector<Pattern> P;
void patterns(vector<int>&v,int rem,int lo,I pen,int sum){
    P.push_back({v,v.empty()?3:2+sum,v.empty()?3:v.back()+2,pen});
    for(int a=lo;a<=min(20,rem);++a){v.push_back(a);I den=6*(a+2);assert(L%den==0);patterns(v,rem-a,a,pen+a*(a-1)*(L/den),sum+a);v.pop_back();}
}
struct Prefix{vector<Aff> q;Poly removed;};
vector<Prefix> prefixes(I j){
    vector<Prefix> ret(46);vector<Aff> q{{j,1}};Poly removed;
    for(int g=1;g<=45;g++){
        sort(q.begin(),q.end(),lessA);ret[g]={q,removed};if(g==45)break;
        Aff x=q.back();q.pop_back();removed=removed+cut(x,j);
        assert(x.mid()>=2);I p=1;while(4*p<=x.mid())p*=2;
        assert(p>=2); // largest actual size >= T/g >=128/44 >2
        // For T in the open interval no power-of-two or 3p/2 crossing.
        I h=(x.mid()<=3*p)?p/2:p;
        q.push_back({h,0});q.push_back({x.a-h,x.b});
    }
    return ret;
}
Poly value(const Pattern&p,const Prefix&pr,I j){
    Poly v{p.pen*j*j,2*p.pen*j,p.pen};v=v-pr.removed;
    auto q=pr.q;
    for(size_t t=0;t+1<p.v.size();t++){
        sort(q.begin(),q.end(),lessA);int r=p.v[t]+1;assert((int)q.size()>=r);
        Aff y{0,0};for(int i=0;i<r;i++){y.a+=q[i].a;y.b+=q[i].b;}
        q.erase(q.begin(),q.begin()+r);q.push_back(y);v=v+cut(y,j);
    }
    assert((int)q.size()==(p.v.empty()?3:p.v.back()+2));return v;
}
W eval(Poly p,I num,I den){return (W)p.c*den*den+(W)p.b*num*den+(W)p.a*num*num;}
// Check strict positivity of a polynomial on a closed rational interval.
bool pos(Poly p,I left,I right,I den){
    if(eval(p,left,den)<=0||eval(p,right,den)<=0)return false;
    if(p.a>0&&(W)(-p.b)*den>2*(W)p.a*left&&(W)(-p.b)*den<2*(W)p.a*right)
        return 4*(W)p.a*p.c>(W)p.b*p.b;
    return true;
}
int best(const vector<Poly>&v,int cap,I num,I den){
    int idx=-1;W score=0;
    for(int i=0;i<(int)P.size();i++)if(P[i].cap<=cap){W s=eval(v[i],num,den);if(idx<0||s<score){idx=i;score=s;}}
    assert(idx>=0);return idx;
}
// Exact sign of A+B*sqrt(6). Opposite signs are compared by squares.
int sign(W x){return (x>0)-(x<0);}
int sign_sqrt6(W A,W B){
    if(!A)return sign(B);
    if(!B)return sign(A);
    if(sign(A)==sign(B))return sign(A);
    return sign(A)*sign(A*A-6*B*B);
}
int index_of(int fours,int d){
    vector<int> v(fours,2);v.push_back(d-2);
    for(int i=0;i<(int)P.size();i++)if(P[i].v==v)return i;
    assert(false);return -1;
}
int main(){
    const int sub=8;
    I lcm=1;for(int d=1;d<=22;d++)lcm=std::lcm(lcm,I(d));assert(6*lcm==L);
    vector<int>v;patterns(v,43,2,0,0);assert(P.size()==58754);
    set<int> potential, nearly; I compared=0;map<int,pair<I,I>> unique;
    const int special=index_of(9,13), left=index_of(12,13), right=index_of(6,13);
    set<int> exact_ties;
    // Strict lower bound of 1e-8 on normalized deficit of excluded patterns.
    const I margin=(L*256*256+99999999)/100000000;
    for(I j=128;j<256;j++){
        auto pr=prefixes(j);vector<Poly> vals;vals.reserve(P.size());
        for(const auto&p:P)vals.push_back(value(p,pr[p.g],j));
        for(I i=0;i<sub;i++){
            int witness=best(vals,22,2*i+1,2*sub);
            bool tie=false;
            for(int t=0;t<(int)P.size();t++){
                auto diff=vals[t]-vals[witness];
                if(t!=witness&&eval(diff,2*i+1,2*sub)==0)tie=true;
                if(!pos(diff,i,i+1,sub)){potential.insert(t);if(t==special)assert(j==174);}
                diff.c-=margin;if(!pos(diff,i,i+1,sub))nearly.insert(t);
                compared++;
            }
            if(!tie)unique.emplace(witness,make_pair(j*2*sub+2*i+1,128*2*sub));
        }
        if(j==174){
            // The exceptional pattern is an exact arithmetic mean of the
            // two neighboring patterns on this whole affine interval.
            Poly x=vals[special]-vals[right],y=vals[special]-vals[left];
            assert(x.c+y.c==0&&x.b+y.b==0&&x.a+y.a==0);
            assert(x.a>0&&x.b==156*x.a&&x.c==-60*x.a);
            // At u=-78+32*sqrt(6), reduce each difference using u^2=60-156u.
            for(int t=0;t<(int)P.size();t++){
                auto q=vals[t]-vals[right];
                W A=(W)q.b-156*(W)q.a,B=(W)q.c+60*(W)q.a;
                int s=sign_sqrt6(B-78*A,32*A);
                assert(s>=0);if(!s)exact_ties.insert(t);
            }
            assert((exact_ties==set<int>{left,right,special}));
            cout<<"exact three-pattern tie at theta=(3+sqrt(6))/4\n";
        }
        if(j==172){
            int i=best(vals,14,0,1),t=best(vals,22,0,1);
            I diff=vals[i].c-vals[t].c;
            assert((W)diff*776580==1073*(W)L*j*j);
            cout<<"phase 43/32 gap 1073/776580\n";
        }
    }
    assert(potential==nearly);
    const vector<pair<int,int>> expected={{14,14},{13,13},{13,14},{13,15},
        {12,12},{12,13},{12,14},{11,11},{11,12},{11,13},{10,10},{10,11},{10,12},
        {9,9},{9,10},{9,11},{9,13},{8,8},{8,9},{8,10},{7,9},{7,10},
        {6,10},{6,11},{6,13},{5,12}};
    set<int> expected_ids;for(auto [f,d]:expected)expected_ids.insert(index_of(f,d));
    assert(potential==expected_ids&&unique.size()==25&&!unique.count(special));
    for(int i:potential)assert(i==special||unique.count(i));
    cout<<"PASS "<<P.size()<<" degree patterns; "<<128*sub<<" subintervals; "<<compared<<" comparisons; "<<potential.size()<<" possible patterns; raw margin "<<margin<<"\n";
    cout<<"unique witnesses "<<unique.size()<<"\n";
    for(int i:potential){
        auto&p=P[i];assert(p.v.size()>=2&&p.v.back()>=6&&p.v.back()<=13);
        assert(all_of(p.v.begin(),p.v.end()-1,[](int a){return a==2;}));
        cout<<p.v.size()-1<<" fours, one "<<p.v.back()+2; if(unique.count(i))cout<<" unique at "<<unique[i].first<<"/"<<unique[i].second;cout<<"\n";
    }
}
