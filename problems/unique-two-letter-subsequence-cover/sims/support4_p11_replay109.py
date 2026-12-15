#!/usr/bin/env python3
"""Exact p=11 replay using the pinned p=12 generator. No search cutoff."""
from pathlib import Path
import subprocess
import tempfile
import support4_p12_replay109 as previous
from support4_p12_replay109 import change, pinned


def four_source():
    s=previous.four_source()
    s=change(s,'W=10','W=9')
    s=change(s,'Q(8-k)','Q(7-k)')
    return change(s,'for(int k=0;k<=4;k++){auto [name,R]=P[z]',
                    'for(int k=0;k<=3;k++){auto [name,R]=P[z]')


def three_source():
    s=previous.four_source()
    s=change(s,'W=10','W=9')
    s=change(s,'array<int,4>> th','array<int,3>> th')
    s=change(s,'for(int a=0;a<W;a++)if(R[0]>>a&1)for(int b=0;b<W;b++)if(R[1]>>b&1)for(int c=0;c<W;c++)if(R[2]>>c&1)for(int d=0;d<W;d++)if(R[3]>>d&1)th.push_back({a,b,c,d});','for(int a=0;a<W;a++)if(R[0]>>a&1)for(int b=0;b<W;b++)if(R[1]>>b&1)for(int c=0;c<W;c++)if(R[2]>>c&1)th.push_back({a,b,c});')
    s=change(s,'n+tcount[x]-a<=4&&(!(n+tcount[x]-a==4)||h+a<=K)','n+tcount[x]-a<=3&&(!(n+tcount[x]-a==3)||h+a<=K)')
    s=change(s,'j<4;j++){int c=a&R[j]','j<3;j++){int c=a&R[j]')
    s=s.replace('nc[x]>=4','nc[x]>=3').replace('nc[x]==4','nc[x]==3')
    return s[:s.index('vector<pair<string,vector<int>>> patterns()')]+'''vector<pair<string,vector<int>>> patterns(){vector<pair<string,vector<int>>> ret;
 for(int a=0;a<=2;a++)for(int b=a;b<=2;b++)for(int c=b;c<=2;c++){
  if((a==0)+(b==0)+(c==0)>1)continue;
  vector<int> R;int x=1;for(int s:{a,b,c}){int m=1;for(int i=0;i<s;i++)m|=1<<x++;R.push_back(m);}ret.push_back({"star"+to_string(a)+to_string(b)+to_string(c),R});
 }
 for(int n=0;n<=3;n++){vector<int> r={1|2,1|4,2|4};for(int i=0;i<n;i++)r[i]|=1<<(3+i);ret.push_back({"triangle"+to_string(n),r});}
 return ret;
}
int main(){auto P=patterns();if(P.size()!=11)return 2;uint64_t total=0;int tested=0;for(auto [name,R]:P){Solver s(R,4,0);bool ok=s.run();cout<<name<<" k=4 H="<<s.H.size()<<" M="<<s.M.size()<<" nodes="<<s.nodes<<" "<<(ok?"SAT":s.timeout?"UNKNOWN":"UNSAT")<<endl;if(ok||s.timeout)return 1;total+=s.nodes;tested++;}cout<<"PASS "<<tested<<" cases, "<<total<<" exact search nodes"<<endl;}
'''


def main():
    pinned('support4_p12_replay109.py','3dba7ecd289d75b1d7ece43cdf9644a0e6af65c8')
    ns={};exec(previous.high_source(),ns)
    cases=[(11,k,q,b,False) for k,q in ((1,5),(2,4),(3,3)) for b in (False,True)]+[(11,2,3,True,True)]
    wants=[(162,57,151,24213,0,0,0),(243,51,162,7822,0,0,0),
           (162,57,151,15339,1092,2844,0),(243,51,162,5830,200,400,0),
           (162,57,151,12154,8772,24057,0),(243,51,162,2759,784,2132,0),
           (729,41,75,225,0,0,0)]
    for case,want in zip(cases,wants):
        got=ns['check'](*case);print(case,got,flush=True);assert got==want
    with tempfile.TemporaryDirectory() as d:
        src=Path(d)/'check.cpp';exe=Path(d)/'check'
        src.write_text(four_source());subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
        for lo,hi,nodes in [(0,2,841244),(3,5,1660938),(6,8,3290123),(9,13,1668436)]:
            out=subprocess.check_output([str(exe),str(lo),str(hi)],text=True);print(out,end='',flush=True)
            assert out.splitlines()[-1]==f'PASS {4*(hi-lo+1)} cases, {nodes} exact search nodes'
        src.write_text(three_source());subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
        out=subprocess.check_output([str(exe)],text=True);print(out,end='',flush=True)
        assert out.splitlines()[-1]=='PASS 11 cases, 82330 exact search nodes'
    print('PASS seven high cases, 56 four-nonhome cases, 11 three-nonhome/four-home cases')


if __name__=='__main__': main()
