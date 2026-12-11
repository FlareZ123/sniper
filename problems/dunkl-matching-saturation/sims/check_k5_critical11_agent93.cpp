#define A93_SPLITS_LIBRARY
#include "check_k5_splits11_agent93.cpp"
#undef A93_SPLITS_LIBRARY
// pairMask[n][S] for the complete edge mask on S.
V pm10[1024],pm11[2048],row11[11][2048];
void masks(){for(int m=0;m<1024;m++){int k=0;for(int a=0;a<10;a++)for(int b=a+1;b<10;b++,k++)if((m>>a&1)&&(m>>b&1))pm10[m]|=1ull<<k;}for(int m=0;m<2048;m++){for(int a=0;a<11;a++)for(int b=a+1;b<11;b++)if((m>>a&1)&&(m>>b&1))pm11[m]|=1ull<<ix11[a][b];for(int a=0;a<11;a++)for(int b=0;b<11;b++)if(a!=b&&(m>>b&1))row11[a][m]|=1ull<<ix11[a][b];}}
// Exact union of all 4-separators of a 10-vertex, 4-connected parent.
// Return -1 if parent fails 4-connectivity.
int parentCuts(const Adj&a){U T=0;for(int i=0;i<10;i++)if(pc(a[i])==5)T|=1023^(a[i]|(1u<<i));
 for(int i=0;i<10;i++)for(int j=i+1;j<10;j++){U s=a[i]&a[j];int d=pc(s);if(d>=5)return -1;if(d==4)T|=1023^(s|(1u<<i)|(1u<<j));if(d>=3)for(int k=j+1;k<10;k++){U t=s&a[k];int c=pc(t);if(c>=4)return -1;if(c==3)T|=1023^(t|(1u<<i)|(1u<<j)|(1u<<k));}}
 return T;
}
// All 5-cuts in an eligible 11-vertex graph are complements of a six-set
// containing a spanning biclique in the complement (1+5,2+4,3+3).
bool critical(const Adj&a){V covered=0,comp=0;for(int i=0;i<11;i++){comp|=row11[i][a[i]];if(pc(a[i])==5)covered|=pm11[2047^(a[i]|(1u<<i))];}
 for(int i=0;i<11;i++)for(int j=i+1;j<11;j++){U s=a[i]&a[j];int d=pc(s);if(d>=5)return false;if(d==4)covered|=pm11[2047^(s|(1u<<i)|(1u<<j))];if(d>=3)for(int k=j+1;k<11;k++){U t=s&a[k];int c=pc(t);if(c>=4)return false;if(c==3)covered|=pm11[2047^(t|(1u<<i)|(1u<<j)|(1u<<k))];}}
 return ((((1ull<<55)-1)^comp)&~covered)==0;
}
int main(){init11();masks();unordered_set<V> types;long long parent=0,pcgood=0,pfilter=0,ext=0,criticalLabeled=0;for(int cap=4;cap<=5;cap++){ifstream f("maxdeg"+to_string(cap)+"_n10.bin",ios::binary);if(!f)return 1;long long p0=parent,g0=pcgood,f0=pfilter,e0=ext,c0=criticalLabeled;for(V x;f.read((char*)&x,8);){parent++;Adj a=decode(x,10);int T=parentCuts(a);if(T<0)continue;pcgood++;U forced=1023^T,allowed=0;for(int i=0;i<10;i++)if(pc(a[i])<cap)allowed|=1u<<i;
 if(forced&~allowed||pc(forced)>cap)continue;pfilter++;U free=allowed^forced;for(U s=free;;s=(s-1)&free){U q=s|forced;if((cap==5&&pc(q)==5)||(cap==4&&pc(q)<=4)){ext++;Adj b=a;b[10]=q;for(U t=q;t;t&=t-1)b[low(t)]|=1u<<10;if(critical(b)){criticalLabeled++;types.insert(canon(b,11));}}
 if(!s)break;}}
 cout<<"cap="<<cap<<" parents="<<parent-p0<<" parent4conn="<<pcgood-g0<<" rootfilter="<<pfilter-f0<<" extensions="<<ext-e0<<" criticalLabeled="<<criticalLabeled-c0<<" types cumulative="<<types.size()<<endl;}
 vector<V>v(types.begin(),types.end());sort(v.begin(),v.end());map<int,long long>hist;long long bad=0,nonunit=0;for(V x:v){auto[r,u]=rankZ11(x);hist[r]++;if(r<132||u<r){bad++;if(u<r)nonunit++;cout<<"BAD "<<x<<" rank="<<r<<" units="<<u<<endl;}}cout<<"critical types="<<types.size()<<" bad="<<bad<<" nonunit="<<nonunit<<" rows="<<used11<<" largest="<<largest11<<endl;for(auto[r,c]:hist)cout<<"rank "<<r<<" count "<<c<<endl;assert(types.size()==272&&bad==0&&nonunit==0&&used11==121605&&largest11==4);return 0;}
