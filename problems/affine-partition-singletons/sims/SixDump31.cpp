#define main higher_main
#include "SixHigher31.cpp"
#undef main
int main(){setup();ifstream in("allow.txt");auto aa=load(in);map<int,int> id;for(int i=0;i<(int)aa.size();i++)id[aa[i].A]=i;ifstream f("high0.txt");string flag;int A;array<int,6> l,p;while(f>>flag>>A){if(flag!="PASS")abort();for(int&x:l)f>>x;for(int&x:p)f>>x;setw(A);Data D(aa[id[A]],l,p);Vec c=D.B[0];int v=inv(c[0]);for(int&x:c)x=mod(x*v);Sol s=D.second(c);if(!s.ok||!s.basis.empty()||!D.higher(c,s.x)||!D.cr.empty())abort();printf("%d",A);for(int x:l)printf(" %d",x);puts("");for(int i=0;i<6;i++){int a=0,b=0;if(i>0){int k=i==1?0:1+2*(i-2);a=s.x[k];if(i>1)b=s.x[k+1];}for(int x=0;x<17;x++)if(D.d[i][x]>=0)printf("%d %d %d\n",x,mod(l[i]/17*x+l[i]%17),mod(a+b*x+c[i]*D.d[i][x]));}}
}
